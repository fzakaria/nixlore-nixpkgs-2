From: "jabranham" <jabranham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syncthing relies on insecure version of go
Date: Sun, 21 Feb 2021 14:10:04 +0000
Message-ID: <113906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113906
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Syncthing refuses to install from the unstable channel

**To Reproduce**
Steps to reproduce the behavior:
1. nix-shell -p syncthing

`error: Package ‘go-1.14.15’ in /nix/store/pspr3icn3frvzv0nnqikcsd0qw22vpk9-nixos-20.09.3223.38eaa62f283/nixos/pkgs/development/compilers/go/1.14.nix:247 is marked as insecure, refusing to evaluate.`


**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.97, NixOS, 20.09.3160.5c53c720ff6 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3223.38eaa62f283, nixos-unstable-21.03pre249162.1dc37370c48"`
 - channels(alex): `"unstable-21.05pre271444.9816b99e71c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

@peterhoeg @andrew-d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113906
