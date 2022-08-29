From: "rndmono" <rndmono@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: newlib fails to cross-compile for arm-embedded
Date: Mon, 29 Aug 2022 14:40:03 +0000
Message-ID: <188817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188817
X-GitHub-Login: rndmono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build nixpkgs#pkgsCross.arm-embedded.buildPackages.newlib`

### Build log
I believe the relevant errors are
```
[...]
/nix/store/1b9p07z77phvv2hf6gm9f28syp39f1ag-bash-5.1-p16/bin/bash: line 1: arm-none-eabi-cc: command not found
[...]
/nix/store/1b9p07z77phvv2hf6gm9f28syp39f1ag-bash-5.1-p16/bin/bash: line 3: arm-none-eabi-ar: command not found
[...]
```
full output here: https://gist.github.com/rndmono/b18bee838ef7e497dd17b1672ef72f87

### Notify maintainers
@Ericson2314 @matthewbauer 

## Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.63, NixOS, 22.05 (Quokka), 22.05.2764.0ba2543f8c8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-hardware, nixos-unstable"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188817
