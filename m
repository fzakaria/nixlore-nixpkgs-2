From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cryptopp: 8.6.0 -> 8.7.0
Date: Sun, 27 Nov 2022 13:14:35 +0000
Message-ID: <203253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203253
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://github.com/weidai11/cryptopp/releases/tag/CRYPTOPP_8_7_0

Note there is a bogus CVE ID assigned to versions <= 8.6.0 (CVE-2021-43398).
See upstream discussion for more information https://github.com/weidai11/cryptopp/issues/1080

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- postgis
- python310Packages.worldengine
- python39Packages.worldengine
- rockbox_utility

  9 packages failed to build:

- apacheHttpdPackages.mod_tile
- mysql-workbench
- perl534Packages.Tirex
- perl536Packages.Tirex
- python310Packages.cartopy
- python310Packages.rlax
- python39Packages.cartopy
- python39Packages.rlax
- t-rex

  55 packages built:

- amule
- amule-daemon
- amule-gui
- amule-web
- cie-middleware-linux
- cloudcompare
- cryptopp
- entwine
- gdal (python310Packages.gdal)
- gmt
- gplates
- grass
- libLAS
- mapcache
- mapnik
- mapproxy
- mapserver
- megacmd
- megasync
- merkaartor
- openorienteering-mapper
- paraview
- pdal
- postgresql11Packages.postgis
- postgresql12Packages.postgis
- postgresql13Packages.postgis
- postgresql14Packages.postgis
- postgresql15Packages.postgis
- python310Packages.asf-search
- python310Packages.bsuite
- python310Packages.fiona
- python310Packages.geopandas
- python310Packages.osmnx
- python310Packages.plotnine
- python310Packages.pygmt
- python310Packages.python-mapnik
- python310Packages.rasterio
- python310Packages.wktutils
- python39Packages.asf-search
- python39Packages.bsuite
- python39Packages.fiona
- python39Packages.gdal
- python39Packages.geopandas
- python39Packages.osmnx
- python39Packages.plotnine
- python39Packages.pygmt
- python39Packages.python-mapnik
- python39Packages.rasterio
- python39Packages.wktutils
- pytrainer
- qmapshack
- rockbox-utility
- saga
- sumo
- udig

It seems there is no new failures.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203253
base-commit: 890a64a8ced96bc0f2a5e7d6ded0333ec565fbfb
