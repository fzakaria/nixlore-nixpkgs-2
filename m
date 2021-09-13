From: "viniciusmuller" <viniciusmuller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.fzf-vim is broken
Date: Mon, 13 Sep 2021 13:56:25 +0000
Message-ID: <137652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137652
X-GitHub-Login: viniciusmuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Fzf.vim's commands are not working.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the latest nixpkgs `vimPlugins.fzf-vim` plugin
2. Open neovim and use the command `:Files` or any other fzf Ex commands

### Expected behavior
Fzf commands should work

### Additional context
Error message inside neovim
```
Error detected while processing function fzf#vim#files[15]..<SNR>55_fzf[21]..fzf#run[63]..<SNR>27_execute_term[93]..<SNR>27_d
opopd:
line   20:
E716: Key not present in Dictionary: "dir && (!&autochdir || w:fzf_pushd.bufname ==# bufname(''))"
E15: Invalid expression: s:fzf_getcwd() ==# w:fzf_pushd.dir && (!&autochdir || w:fzf_pushd.bufname ==# bufname(''))
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
~ at 10:53:47
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.62, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137652
