From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix run disabled by default on NixOS 22.05
Date: Tue, 26 Apr 2022 18:53:27 +0000
Message-ID: <170465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170465
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On a fresh install of NixOS:

```
[x@nixos:~]$ nix run nixpkgs.geekbench
error: experimental Nix feature 'nix-command' is disabled; use '--extra-experimental-features nix-command' to override
```

This works on NixOS 21.11, so it's a regression.

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior
Nix should work by default on NixOS.

### Additional context
Does also apply to other nix commands like nix shell.

### Notify maintainers
@eelco @lovesegfault @artturin

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170465
