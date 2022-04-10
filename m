From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XFCE 4 locker doesn't have a trivial option to disable
Date: Sun, 10 Apr 2022 21:19:23 +0000
Message-ID: <168188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168188
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
https://github.com/NixOS/nixpkgs/pull/165873 introduced a locker by consequence if you enable the XFCE4 DE and the new locker replaces any other already defined without a trivial way to disable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup any other locker using something like `programs.xss-lock`
2. XFCE4 locker is used anyway

### Expected behavior
A way to enable XFCE4 stuff but without the locker, it can be enabled by default but with a option to disable.

### Screenshots
(I can't screenshot on the lockscreen)

### Additional context
- This is the current commit of my config: https://github.com/lucasew/nixcfg/tree/dff3df3bd593f699e994df173bae0b33f255813a

### Notify maintainers

@symphorien

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
lucasew@acer-nix ~ 0$ nix-shell -p nix-info --run "nix-info -m"
warning: 'https://lucasew.cachix.org' does not appear to be a binary cache
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/j4iivykw30p7318k9fjzqggdys9a2msh-bash-interactive-5.1-p16-dev
copying path '/nix/store/j4iivykw30p7318k9fjzqggdys9a2msh-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.1, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - nixpkgs: `/nix/store/zqkr485yci9dzvv1pa4fi6p7673y67zl-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168188
