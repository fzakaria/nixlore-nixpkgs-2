From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [22.11] python3Packages.cairosvg: apply patch for CVE-2023-27586
Date: Tue, 28 Mar 2023 19:28:56 +0000
Message-ID: <223623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223623
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://github.com/Kozea/CairoSVG/security/advisories/GHSA-rwmf-w63j-p7gv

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

Result of `nixpkgs-review pr 223623` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages built:

- mirage-im
- python310Packages.Nikola
- python310Packages.Nikola.dist
- python310Packages.cairosvg
- python310Packages.cairosvg.dist
- python310Packages.pygal
- python310Packages.pygal.dist
- python310Packages.wavedrom
- python310Packages.wavedrom.dist
- python39Packages.Nikola
- python39Packages.Nikola.dist
- python39Packages.cairosvg
- python39Packages.cairosvg.dist
- python39Packages.pygal
- python39Packages.pygal.dist
- python39Packages.wavedrom
- python39Packages.wavedrom.dist
- skytemple
- skytemple.dist
- streamdeck-ui
- streamdeck-ui.dist

---
GitHub: https://github.com/NixOS/nixpkgs/pull/223623
base-commit: be093f200f6ac6404c5904ac4c3e745c18fffcc9
