From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pantheon.appcenter: 7.1.0 -> 7.2.0
Date: Thu, 09 Feb 2023 01:34:07 +0000
Message-ID: <215421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215421
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- [`AppListUpdateView: Rewrite with ListStore (#1979)`](https://github.com/elementary/appcenter/commit/67e5f63a7df8e02a174c2cd9d6e2f5a78edced6a)
- [`AppListUpdateView: Show when up to date (#1980)`](https://github.com/elementary/appcenter/commit/474346a565b9edbde2899e039fe2bf15eaf6baa4)
- [`Update flatpak.vapi (#1991)`](https://github.com/elementary/appcenter/commit/630bb71510c449821278d7bbe84d7c905ce02fb6)
- [`Flatpak repair (#1983)`](https://github.com/elementary/appcenter/commit/0b55f8435004007ccea66416c833930202af596e)
  - Files: `meson.build`
  - Keywords: `bin` `usr` `exec`
- [`Update appcenter.metainfo.xml.in`](https://github.com/elementary/appcenter/commit/af0b347011a91180dc497426c79fc67a1ab2c2e2)
- [`Update appcenter.metainfo.xml.in`](https://github.com/elementary/appcenter/commit/65f7e2443fb58675deafce446fadf5d33ffb7f7f)
- [`metainfo: Fix wrongly formated XML`](https://github.com/elementary/appcenter/commit/1d6757989e219e783e4bb0c6dadaf9107e56fb0f)
- [`CategoryView: Fix crash (#1993)`](https://github.com/elementary/appcenter/commit/9f67463e5329ed71fa700c230d654e7a0ef5a497)
- [`Update appcenter.metainfo.xml.in (#1995)`](https://github.com/elementary/appcenter/commit/19c7d54f4b4b004547cabdb30f6db8eccaf2121d)
- [`AppInfoView: inline namespace (#1996)`](https://github.com/elementary/appcenter/commit/4b5ab575c31bbbecc8685b52b4f8c0c217d4a037)
- [`Release 7.2.0 (#1992)`](https://github.com/elementary/appcenter/commit/9a5ecce7f5ad24f79dfe912a40ffaafce8b50019)
  - Tags: `7.2.0`
  - Files: `meson.build`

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215421
base-commit: 2ea3ab5e877f836a71dc50d7352da40814690ca8
