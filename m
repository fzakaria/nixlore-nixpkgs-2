From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_contrast:_0.0.3_=E2=86=92_0.0.5?=
Date: Wed, 09 Feb 2022 03:38:50 +0000
Message-ID: <158743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158743
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://gitlab.gnome.org/World/design/contrast/-/compare/0.0.3...0.0.4
https://gitlab.gnome.org/World/design/contrast/-/compare/1491dd15...0.0.4
https://gitlab.gnome.org/World/design/contrast/-/compare/0.0.4...0.0.5

Maybe...

- ... libhandy_0 is no longer needed after [ported to GTK4](https://gitlab.gnome.org/World/design/contrast/-/commit/78478151b07cac37f5cddf52f89c86c400842b5f).
- ... libsass is no longer needed after [this change](https://gitlab.gnome.org/World/design/contrast/-/commit/894f423d7f6c124940b3b9b1ef29b1eaeac48439).
- ... the license is gpl3Plus as mentioned [here](https://gitlab.gnome.org/World/design/contrast/-/blob/0.0.5/meson.build#L4).
- ... dbus is no longer need after [switched to zbus](https://gitlab.gnome.org/World/design/contrast/-/commit/33b28cc651ecea7f61be1a081107379c5511369a).

###### Things done

- [x] Tested picking a color from screen.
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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/158743
base-commit: d818fd7e7115f0e0a3d821d454f818d7003ffa36
