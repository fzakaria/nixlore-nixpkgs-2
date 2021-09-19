From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rpm: 4.16.1.3 -> 4.17.0
Date: Sun, 19 Sep 2021 20:24:37 +0000
Message-ID: <138566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138566
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://rpm.org/wiki/Releases/4.17.0

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- lattice-diamond
- python38Packages.mkl-service
- python39Packages.mkl-service

  55 packages built:

- aliza
- bluejeans-gui
- clair
- clmagma
- createrepo_c
- dell-530cdn
- diffoscope
- diffoscopeMinimal
- doodle
- drawio
- dsseries
- dtrx
- ec2-utils
- epkowa
- epm
- epson-201106w
- epson-workforce-635-nx625-series
- epson_201207w
- flatpak-builder
- gnunet
- gnunet-gtk
- gutenprintBin
- hpmyroom
- hqplayer-desktop
- hqplayerd
- hydra-unstable
- intel-ocl
- libdnf
- libextractor
- libmodulemd
- libsolv
- megacli
- microdnf
- micromamba
- mkl
- nice-dcv-client
- nix-template-rpm
- perl532Packages.RPM2
- perl534Packages.RPM2
- postscript-lexmark
- python38Packages.libmodulemd
- python38Packages.osc
- python38Packages.rpm
- python39Packages.libmodulemd
- python39Packages.osc
- rpm (python39Packages.rpm)
- realvnc-vnc-viewer
- rpm-ostree
- rpmextract
- scaleft
- snowsql
- taler-exchange
- taler-merchant
- vk-messenger
- yandex-disk

---
GitHub: https://github.com/NixOS/nixpkgs/pull/138566
base-commit: 39b0c5ecc5f2991470e5fba4bd83935d88ee0016
