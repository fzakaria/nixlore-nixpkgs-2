From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.cairosvg: 2.6.0 -> 2.7.0
Date: Fri, 24 Mar 2023 22:50:44 +0000
Message-ID: <222966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222966
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes CVE-2023-27586.

https://github.com/Kozea/CairoSVG/releases/tag/2.7.0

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

No new failures.

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- buildbot-full (python310Packages.buildbot-full)
- python311Packages.buildbot-full
- skytemple
- skytemple.dist

  26 packages built:

- glaxnimate
- mirage-im
- printrun
- printrun.dist
- python310Packages.buildbot-plugins.badges
- python310Packages.buildbot-plugins.badges.dist
- python310Packages.cairosvg
- python310Packages.cairosvg.dist
- python310Packages.nikola
- python310Packages.nikola.dist
- python310Packages.pygal
- python310Packages.pygal.dist
- python310Packages.wavedrom
- python310Packages.wavedrom.dist
- python311Packages.buildbot-plugins.badges
- python311Packages.buildbot-plugins.badges.dist
- python311Packages.cairosvg
- python311Packages.cairosvg.dist
- python311Packages.nikola
- python311Packages.nikola.dist
- python311Packages.pygal
- python311Packages.pygal.dist
- python311Packages.wavedrom
- python311Packages.wavedrom.dist
- streamdeck-ui
- streamdeck-ui.dist

---
GitHub: https://github.com/NixOS/nixpkgs/pull/222966
base-commit: 2e4e45290e8a0e178642ae2414de558ecca0041a
