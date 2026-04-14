bindkey -e

zstyle ':fzf-tab:*' fzf-pad 8

typeset -U path cdpath fpath manpath

# Add plugin directories to PATH and fpath
plugin_dirs=(
  zsh-autosuggestions zsh-completions zsh-syntax-highlighting fzf-tab
)
for plugin_dir in "${plugin_dirs[@]}"; do
  path+="$HOME/.zsh/plugins/$plugin_dir"
  fpath+="$HOME/.zsh/plugins/$plugin_dir"
done
unset plugin_dir plugin_dirs


autoload -U compinit && compinit
source /share/zsh-autosuggestions/zsh-autosuggestions.zsh
ZSH_AUTOSUGGEST_STRATEGY=(history)


eval "$(/bin/zoxide init zsh )"

# Source plugins
plugins=(
  zsh-autosuggestions/share/zsh-autosuggestions/zsh-autosuggestions.zsh
  zsh-completions/share/zsh-completions/zsh-completions.zsh
  zsh-syntax-highlighting/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  fzf-tab/share/fzf-tab/fzf-tab.plugin.zsh
)
for plugin in "${plugins[@]}"; do
  [[ -f "$HOME/.zsh/plugins/$plugin" ]] && source "$HOME/.zsh/plugins/$plugin"
done
unset plugin plugins

HISTSIZE="10000"
SAVEHIST="10000"

HISTFILE="$HOME/.zsh_history"
mkdir -p "$(dirname "$HISTFILE")"

if [[ $options[zle] = on ]]; then
  source <(/bin/fzf --zsh)
fi

# Set shell options
set_opts=(
  HIST_FCNTL_LOCK HIST_IGNORE_DUPS HIST_IGNORE_SPACE SHARE_HISTORY
  NO_APPEND_HISTORY NO_EXTENDED_HISTORY NO_HIST_EXPIRE_DUPS_FIRST
  NO_HIST_FIND_NO_DUPS NO_HIST_IGNORE_ALL_DUPS NO_HIST_SAVE_NO_DUPS
)
for opt in "${set_opts[@]}"; do
  setopt "$opt"
done
unset opt set_opts

function yy() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXX")"
  command yazi "$@" --cwd-file="$tmp"
  if cwd="$(<"$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
    builtin cd -- "$cwd"
  fi
  rm -f -- "$tmp"
}

source "/etc/profile.d/wezterm.sh"

eval "$(/bin/pay-respects zsh --alias)"

eval "$(/bin/oh-my-posh init zsh --config $HOME/.config/oh-my-posh/config.json)"

alias -- c=clear
alias -- cat=bat
alias -- cd=z
alias -- celar=clear
alias -- e=exit
alias -- eza='eza --icons auto --group-directories-first --no-quotes --git-ignore '\''--icons=always'\'''
alias -- ga='git add'
alias -- gbr='git branch'
alias -- gc='git commit'
alias -- gcb='git checkout -b'
alias -- gcm='git commit -m'
alias -- gco='git checkout'
alias -- gcu='git add . && git commit -m '\''Update'\'''
alias -- gd='git diff'
alias -- gp='git push'
alias -- gpl='git pull'
alias -- gs='git status'
alias -- la='ls -al'
alias -- ll='eza -l'
alias -- lla='eza -la'
alias -- ls='eza --icons=always --no-quotes'
alias -- lt='eza --tree'
alias -- tree='eza --icons=always --tree --no-quotes'
source /share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
ZSH_HIGHLIGHT_HIGHLIGHTERS=(main)



source /share/zsh-history-substring-search/zsh-history-substring-search.zsh
bindkey "^[[A" history-substring-search-up
bindkey "^[[B" history-substring-search-down
