From: "LovingMelody" <LovingMelody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: programs.hyprland.nvidiaPatches
Date: Sun, 09 Apr 2023 15:23:18 +0000
Message-ID: <225444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225444
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
Enable [programs.hyprland.nvidiaPatches](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/programs/hyprland.nix)

### Build log
```
error: hash mismatch in fixed-output derivation '/nix/store/qgf481lsadz4mm5mxh7wbh3gml87gng1-nvidia.patch?h=hyprland-nvidia-git-id=757614af7729352fda534abe9eb1a88fe77dfe04.drv':
         specified: sha256-A9f1p5EW++mGCaNq8w7ZJfeWmvTfUm4iO+1KDcnqYX8=
            got:    sha256-RuZ6IoXL6tc31v7AVLrZA2/gCwykKuN0bVOqzXeQsVQ=
```
### Additional context

Broken nix config [here](https://gitlab.com/Fuzen-py/configsreborn/-/commit/15e820c1b0d33784f3b725d210ed7ac1b3807b7d):

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
melody in nixos🔒 on  hyprland-nvidia-npkgs-unstable [?] 
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.9-zen1, NixOS, 23.05 (Stoat), 23.05.20230405.da7761c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(aizuzu): `""`
 - channels(melody): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225444
