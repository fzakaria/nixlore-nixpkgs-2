From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?itch:_error:_Package_=E2=80=98electron-11.5.0=E2=80=99_is_marke?= =?utf-8?q?d_as_insecure,_refusing_to_evaluate.?=
Date: Sun, 12 Mar 2023 15:31:39 +0000
Message-ID: <220844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220844
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I can't update my system when itch should be installed:

>error: Package ‘electron-11.5.0’ in /nix/store/5wja3wj4lq4gijjgg2lx3966pf6lzijc-nixos-22.11/nixos/pkgs/development/tools/electron/generic.nix:27 is marked as insecure, refusing to evaluate.

### Steps To Reproduce
Steps to reproduce the behavior:
1. have `itch` in 
2. `nixos-rebuild switch`

### Expected behavior
no error

### Additional context

also reproducible on unstable

i guess electron needs an update

or use a later electron version, if possible

### Notify maintainers

@pasqui23

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.0, NixOS, 22.11 (Raccoon), 22.11.2999.a7cc81913bb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220844
