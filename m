From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [22.05] vlc: 3.0.17.3 -> 3.0.18
Date: Thu, 08 Dec 2022 22:21:53 +0000
Message-ID: <205195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205195
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://code.videolan.org/videolan/vlc/-/raw/3.0.18/NEWS

Fixes CVE-2022-41325.
https://www.videolan.org/security/sb-vlc3018.html

See #204058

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
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review pr 205195` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- elisa
- libsForQt512.elisa
- libsForQt512.phonon-backend-vlc
- libsForQt514.elisa
- libsForQt514.phonon-backend-vlc

  1 package failed to build:

- obs-studio-plugins.obs-ndi

  31 packages built:

- arcan.all-wrapped
- arcan.arcan
- arcan.arcan-wrapped
- arcan.durden-wrapped
- arcan.pipeworld-wrapped
- arcan.prio-wrapped
- arcan.xarcan
- kaffeine
- libsForQt5.elisa
- libsForQt5.phonon-backend-vlc
- libvlc
- live555
- megaglest
- minitube
- obs-studio
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.wlrobs
- openlpFull
- pympress
- python310Packages.python-vlc
- python39Packages.python-vlc
- reaper
- strawberry
- vlc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/205195
base-commit: 00f209ad8c7c04c8e40a579272918a4d3a08f88c
