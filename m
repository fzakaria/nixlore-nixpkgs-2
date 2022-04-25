From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shortwave: 2.0.1 -> 3.0.0
Date: Mon, 25 Apr 2022 00:57:54 +0000
Message-ID: <170168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170168
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

**Changelog:**

> release version="3.0.0" date="2022-04-23
> Version 3.0.0 is a stable release, with the following major improvements since 2.0.1:
>
> - Updated user interface that uses the new Adwaita design, with many improvements.
> - Support for the new GNOME 42 dark mode.
> - New option to add private stations to the library, which should not (or cannot) be available on radio-browser.info (e.g. local network or paid streams).
> - Display station bitrate information, which can also be used as a sorting option.
> - Save station data to disk so that it is still available when a station gets removed from the online database.
> - New button on the search page that allows to sort the search results.
> - Overhauled station dialog, with more clearly displayed information.
> - Update desktop notification on song change instead of generating a new separate notification for each song.
> - Shortwave can now be used normally, even if radio-browser.info is offline / unavailable.
>
> Besides these improvements, this version also includes many changes
> under the hood changes, so many crashes and other bugs have been
> fixed. It also contains updated translations for 31 different
> languages.

https://gitlab.gnome.org/World/Shortwave/-/commit/1c698e980fd0077c68c34dcec5264e8c50c69ae8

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170168
base-commit: b43d3db76831cb80db01dd2ed50d66175fa2a325
