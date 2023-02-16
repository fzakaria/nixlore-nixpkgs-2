From: "ryanswrt" <ryanswrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openmm
Date: Thu, 16 Feb 2023 03:03:46 +0000
Message-ID: <216577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216577
X-GitHub-Login: ryanswrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build github:nixos/nixpkgs#openmm`
or 
1. `nix build github:nixos/nixpkgs/nixos-unstable#openmm`

### Build log

https://gist.github.com/ryanswrt/757f4b9e6fab558793c86da372437b1a

### Additional context

Still works around  fab09085df1b60d6a0870c8a89ce26d5a4a708c2 - but has been broken for at least 3 days in nixos-unstable

### Notify maintainers

@sheepforce 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[nix-shell -p nix-info --run "nix-info -m"                                                               feat/qscore-workflow * ] 10:59 AM
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.9-zen1, SnowflakeOS, 23.05 (Stoat), 23.05.20230204.0591d6b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(ryanswart): `"nixos, nixpkgs"`
 - nixpkgs: `/home/ryanswart/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216577
