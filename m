From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gamescope: 3.11.49 -> 3.11.52-beta6
Date: Sat, 04 Mar 2023 18:52:16 +0000
Message-ID: <219548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219548
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOTE: This PR will probably be updated a few times until the eventual release of gamescope 3.11.52

- openvr: init at 1.23.8:
  - SDK for interacting with SteamVR, [Project page](https://github.com/ValveSoftware/openvr)
  - Patches are the same [as used by Arch Linux](https://github.com/archlinux/svntogit-community/blob/b7924c88fae0fe2026b6cf91f47db4d542a35564/trunk/PKGBUILD)
  - Required by gamescope for running as an OpenVR overlay
- libliftoff: 0.3.0 -> 0.4.0
  - [Changelog](https://gitlab.freedesktop.org/emersion/libliftoff/-/tags/v0.4.0), [Project page](https://gitlab.freedesktop.org/emersion/libliftoff)
  - Bump required by gamescope
- gamescope: 3.11.49 -> 3.11.52-beta6
  - [Project page](https://github.com/Plagman/gamescope)
  - Patches are here to fix the build in its current state. They are probably going to be unneeded for the stable release of 3.11.52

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/219548
base-commit: 07bfc8e6c542c4275bee7da1a25aa6943ab10e67
