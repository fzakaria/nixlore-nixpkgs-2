From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] R: 4.2.3 -> 4.3.0
Date: Mon, 01 May 2023 13:36:57 +0000
Message-ID: <229295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229295
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

R: 4.2.3 -> 4.3.0 along with a mass update of the packages.

Changelog: https://stat.ethz.ch/pipermail/r-announce/2023/000691.html

nixpkgs-review gives the following:
```
4 packages failed to build:
python310Packages.cnvkit python310Packages.cnvkit.dist python311Packages.cnvkit python311Packages.cnvkit.dist

43 packages built:
R diffoscope diffoscope.dist diffoscope.man golden-cheetah-bin ocamlPackages.ocaml-r postgresql11JitPackages.plr postgresql11Packages.plr postgresql12JitPackages.plr postgresql12Packages.plr postgresql13JitPackages.plr postgresql13Packages.plr postgresqlJitPackages.plr postgresql14Packages.plr postgresql15JitPackages.plr postgresql15Packages.plr python310Packages.nbdev python310Packages.nbdev.dist python310Packages.radian python310Packages.radian.dist python310Packages.rchitect python310Packages.rchitect.dist python310Packages.rpy2 python310Packages.rpy2.dist python311Packages.nbdev python311Packages.nbdev.dist python311Packages.radian python311Packages.radian.dist python311Packages.rchitect python311Packages.rchitect.dist python311Packages.rpy2 python311Packages.rpy2.dist quarto rWrapper radianWrapper rstudio rstudio-server rstudioServerWrapper rstudioWrapper sage sageWithDoc spark spark_3_1
```
`python310Packages.cnvkit` and `python311Packages.cnvkit` had failed in the 4.2.2 -> 4.2.3 transition as well.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229295
base-commit: ccde02e9ff2c5789246c40987443954225d46bc1
