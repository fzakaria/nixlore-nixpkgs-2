From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_gnome.epiphany:_41.0_=E2=86=92_41.2?=
Date: Fri, 17 Dec 2021 12:20:02 +0000
Message-ID: <151081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151081
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Diff: https://gitlab.gnome.org/GNOME/epiphany/-/compare/41.0...41.2
For pantheon.epiphany, there is no change in https://github.com/elementary/browser/

#### 41.1 - December 16, 2021 (https://ftp.gnome.org/pub/GNOME/sources/epiphany/41/epiphany-41.1.news)

 * Fix crash opening PDFs not loaded via HTTP (#1611 <https://gitlab.gnome.org/GNOME/epiphany/issues/1611>)
 * Fix CVE-2021-45085, CVE-2021-45086, CVE-2021-45087, CVE-2021-45088 (#1612 <https://gitlab.gnome.org/GNOME/epiphany/issues/1612>)
 * Fix web applications with non-Latin characters (#1626 <https://gitlab.gnome.org/GNOME/epiphany/issues/1626>, #1627 <https://gitlab.gnome.org/GNOME/epiphany/issues/1627>)
 * Fix close button position in Firefox Sync dialog (#1647 <https://gitlab.gnome.org/GNOME/epiphany/issues/1647>)
 * Properly quote desktop file Exec line (!1013 <https://gitlab.gnome.org/GNOME/epiphany/merge_requests/1013>, Martin Puppe)
 * Somewhat improve password manager robustness (!1014 <https://gitlab.gnome.org/GNOME/epiphany/merge_requests/1014>)
 * Use correct tab close button position (!1025 <https://gitlab.gnome.org/GNOME/epiphany/merge_requests/1025>)
 * Various fixes for Firefox bookmark import (!1036 <https://gitlab.gnome.org/GNOME/epiphany/merge_requests/1036>)

#### 41.2 - December 16, 2021 (https://ftp.gnome.org/pub/GNOME/sources/epiphany/41/epiphany-41.2.news)

 * Fix reader mode (!1047 <https://gitlab.gnome.org/GNOME/epiphany/merge_requests/1047>)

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/151081
base-commit: 100db36743794c9779284351d886d27f6c1a8097
