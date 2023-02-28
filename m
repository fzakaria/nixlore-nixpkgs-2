From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pantheon.granite7: 7.1.0 -> 7.2.0
Date: Tue, 28 Feb 2023 04:07:32 +0000
Message-ID: <218735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218735
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Description of changes

This upgrade is needed for Epiphany 44 to support Pantheon.

- [`Add icon and use it (#629)`](https://github.com/elementary/granite/commit/1c51d311013a9c3fabd68426864295fa187d288d)
  - Files: `meson.build`
  - Keywords: `exec`
- [`actions/checkout@v3 (#630)`](https://github.com/elementary/granite/commit/fe41ada7b9c9bd5b43bbee36a00bf27d20b7ce96)
- [`Init: add ensure type (#632)`](https://github.com/elementary/granite/commit/2fa231174ce1b1b0113b5943ffeb7b6f186015a1)
- [`Update granite.appdata.xml.in (#633)`](https://github.com/elementary/granite/commit/f1deeb71c1a79abd6857cb069e05fb365a337ac1)
- [`Add 'since' annotations to things added in 7.1 (#635)`](https://github.com/elementary/granite/commit/caf98fd6108416e6eb444b92879b15fb845035ee)
- [`Add since annotation to new public init method (#636)`](https://github.com/elementary/granite/commit/e23f83b0cc4720b362da5d5e278cd5d6c662d3af)
- [`Release 7.2.0 (#634)`](https://github.com/elementary/granite/commit/e7447e373fa1d2906af4bfcebce30c6193ddaa8f)
  - Tags: `7.2.0`
  - Files: `meson.build`

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218735
base-commit: 501b4fa43992e3297dc00135cfe35ec2be5be969
