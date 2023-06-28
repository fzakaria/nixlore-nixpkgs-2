From: "SignalWalker" <SignalWalker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Waybar
Date: Wed, 28 Jun 2023 14:51:19 +0000
Message-ID: <240353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240353
X-GitHub-Login: SignalWalker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build 'github:nixos/nixpkgs/nixpkgs-unstable#waybar'`

### Build log

https://gist.github.com/SignalWalker/dbfa491e464c0d6c951eb90f30191d69

### Notify maintainers

@FlorianFranzen @minijackson @synthetica @lovesegfault @rodrgz

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.9-zen1-1-zen, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240353
