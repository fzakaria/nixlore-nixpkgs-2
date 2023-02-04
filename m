From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pantheon.elementary-files: 6.2.1 -> 6.2.2
Date: Sat, 04 Feb 2023 05:37:17 +0000
Message-ID: <214490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214490
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- [`Ensure special user directory icon used for bookmark (#2106)`](https://github.com/elementary/files/commit/00b1c2a975aeab378ed6eb1d90c8988f82596add)
- [`CommonJob: Continue the port to Vala (#2097)`](https://github.com/elementary/files/commit/6d615b1242169a446c094b49a9d5bbd905044f8e)
- [`FileOperations: Continue the port to Vala (#2109)`](https://github.com/elementary/files/commit/7e6762c9e7bb5be8bdd182da851c24a9730b8af1)
  - Files: `meson.build`
- [`Add action to Paste Into menu item (#2118)`](https://github.com/elementary/files/commit/c26478562db4c86debb283e65f02dc55f25a74a4)
- [`AbstractDirectoryView: Change double-click setting label (#2107)`](https://github.com/elementary/files/commit/9f2eb9338de5cfbaf488cb9bb9c2b49c132f48ae)
- [`pantheon-files-cloud: Avoid crashes when disconnecting the provider (#2122)`](https://github.com/elementary/files/commit/a6b56655b3785e61a72e63a05fbfef713ecfb07c)
- [`Update appdata and meson.build for next release (#2127)`](https://github.com/elementary/files/commit/4e91dd958566218f2b15114c5f67c12ffefcc0e8)
  - Tags: `6.2.2`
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
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/214490
base-commit: 6556ccb8c9b7a851f550a161d45d6204835e79ba
