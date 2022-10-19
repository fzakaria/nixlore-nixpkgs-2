From: "DrPyser" <DrPyser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.virtualenv fails to build because of dependency on freezegun-1.2.2 not supported for python 2.7
Date: Wed, 19 Oct 2022 16:42:35 +0000
Message-ID: <196784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196784
X-GitHub-Login: DrPyser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build --show-trace nixpkgs#pythonPackages.virtualenv`

### Build log
https://gist.githubusercontent.com/DrPyser/25be8480294fdea1b0dc7b78619d3731/raw/2540fc8e8e88a226a573dc2f07d3d6639a37cecb/nix-build-pythonPackages.virtualenv.log

### Additional context
Trying to setup a basic python 2 development environment with support for virtualenv.

### Notify maintainers
@cillianderoiste 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.55, NixOS, 22.05 (Quokka), 22.05.20220720.26fe761`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos-21.11.337967.573603b7fdb, nixos-unstable"`
 - channels(drpyser): `"home-manager-21.11, nixos-21.11.337011.e7d63bd0d50, nixos-unstable-22.05pre363562.30d3d79b7d3, nixpkgs-22.05pre363562.30d3d79b7d3"`
 - nixpkgs: `/home/drpyser/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196784
