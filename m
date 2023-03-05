From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pantheon.elementary-files: 6.2.2 -> 6.3.0 + nixosTests.pantheon: ensure the password box is focused when login
Date: Sun, 05 Mar 2023 12:02:41 +0000
Message-ID: <219677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219677
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

~~Draft because I want to pick up~~ Picked [elementary/files#2149](//github.com/elementary/files/pull/2149).

- [`Fix click above and below text in listview (#2121)`](https://github.com/elementary/files/commit/29d28c30e92c02717d80bca142cdbb1a4722e0be)
- [`Add AppMenu button to headerbar (#2132)`](https://github.com/elementary/files/commit/917aa874875938e9400ebe8ae5dbd9c8aae36e66)
- [`Update io.elementary.files.appdata.xml.in.in`](https://github.com/elementary/files/commit/4e5ea69e58c48f2f0651ec9a1efc42d2c496ae1f)
- [`Update Undo/Redo button tooltips with operation type (#2137)`](https://github.com/elementary/files/commit/e721ffefeff3c1befec008d766fe6652c52bef52)
- [`HeaderBar: Remove defunct translator comments (#2139)`](https://github.com/elementary/files/commit/a844e311afb9c9af28f9d877ee298713ea466186)
- [`Fix case sensitivity when providing completions for paths (#2059)`](https://github.com/elementary/files/commit/9ec58ab57227832223b95e0cceaa5df51f2524ca)
- [`Rewrite overwrite prompt for link case (#2050)`](https://github.com/elementary/files/commit/a10e4e8bf8a6da638d91bbb643e7b8b4bf1d2f6e)
- [`Fix browsing mtp/ptp devices with a colon in the device name (#1977)`](https://github.com/elementary/files/commit/6e8ea6e56a187ecaaeccda9bd3619294e4df9e15)
- [`Focus FileChooser name entry when saving (#2125)`](https://github.com/elementary/files/commit/a1b9a28fe8c658f2ffb2994fcbdc8175796df04b)
- [`Update appdata 6.3.0 (#2147)`](https://github.com/elementary/files/commit/7281dbac328f1f651312cd4033a7b9520caf4431)
  - Keywords: `dependency`
- [`Release 6.3.0 (#2140)`](https://github.com/elementary/files/commit/aa42466c9ee69bd874e2fca81ba9b89ef9baa104)
  - Tags: `6.3.0`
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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/219677
base-commit: c707238dc262923da5a53a5a11914117caac07a2
