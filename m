From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rpm: 4.18.0 -> 4.18.1
Date: Thu, 27 Apr 2023 11:36:56 +0000
Message-ID: <228509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228509
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Release notes:
https://rpm.org/wiki/Releases/4.18.1

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

No new build failures.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- clmagma
- febio
- hqplayer-desktop
- hqplayerd
- lattice-diamond
- nice-dcv-client

  93 packages built:

- aliza
- apkg
- apkg.dist
- bluejeans-gui
- clair
- createrepo_c
- dell-530cdn
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- doodle
- drawio
- drawio-headless
- dsseries
- dtrx
- dtrx.dist
- epkowa
- epm
- epson-201106w
- epson-201401w
- epson-workforce-635-nx625-series
- epson_201207w
- flatpak-builder
- flatpak-builder.doc
- flatpak-builder.installedTests
- flatpak-builder.man
- gnunet
- gnunet-gtk
- gutenprintBin
- hpmyroom
- hydra_unstable
- intel-ocl
- libdnf
- libextractor
- libmodulemd
- libmodulemd.bin
- libmodulemd.dev
- libmodulemd.devdoc
- libmodulemd.man
- libmodulemd.py (python310Packages.libmodulemd ,python310Packages.libmodulemd.bin ,python310Packages.libmodulemd.dev ,python310Packages.libmodulemd.devdoc ,python310Packages.libmodulemd.man ,python310Packages.libmodulemd.py)
- libsolv
- megacli
- microdnf
- micromamba
- mkl
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- perccli
- perl534Packages.RPM2
- perl534Packages.RPM2.devdoc
- perl536Packages.RPM2
- perl536Packages.RPM2.devdoc
- postscript-lexmark
- python310Packages.mkdocs-drawio-exporter
- python310Packages.mkdocs-drawio-exporter.dist
- python310Packages.mkl-service
- python310Packages.mkl-service.dist
- python310Packages.osc
- python310Packages.osc.dist
- rpm (python310Packages.rpm)
- rpm.debug (python310Packages.rpm.debug)
- rpm.dev (python310Packages.rpm.dev)
- rpm.man (python310Packages.rpm.man)
- python311Packages.libmodulemd (python311Packages.libmodulemd.bin ,python311Packages.libmodulemd.dev ,python311Packages.libmodulemd.devdoc ,python311Packages.libmodulemd.man ,python311Packages.libmodulemd.py)
- python311Packages.mkdocs-drawio-exporter
- python311Packages.mkdocs-drawio-exporter.dist
- python311Packages.mkl-service
- python311Packages.mkl-service.dist
- python311Packages.osc
- python311Packages.osc.dist
- python311Packages.rpm
- python311Packages.rpm.debug
- python311Packages.rpm.dev
- python311Packages.rpm.man
- realvnc-vnc-viewer
- rpm-ostree
- rpm-ostree.dev
- rpm-ostree.devdoc
- rpm-ostree.man
- rpmextract
- scaleft
- snowsql
- storcli
- taler-exchange
- taler-merchant
- tsm-client
- tsm-client-withGui
- utsushi-networkscan
- vk-messenger
- yandex-disk

---
GitHub: https://github.com/NixOS/nixpkgs/pull/228509
base-commit: 79b49e4147a056b4d3d1c34b14fce6feedc19304
