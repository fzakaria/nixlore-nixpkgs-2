From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] treewide: remove issue #56943 workarounds
Date: Thu, 29 Dec 2022 19:27:04 +0000
Message-ID: <208268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208268
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checked with diffoscope+difflog and launching the programs

i have fixed that issue in my other gir PRs https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+author%3Aartturin+gobject-introspection+

Result of `nixpkgs-review pr 208268` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  69 packages built:

- adl
- arandr
- bada-bib
- beets (beetsPackages.beets ,beetsPackages.beets-stable)
- beets-unstable (beetsPackages.beets-unstable)
- beetsPackages.alternatives
- beetsPackages.beets-minimal
- beetsPackages.copyartifacts
- beetsPackages.extrafiles
- blanket
- bubblemail
- cambalache
- cozy
- curtail
- devede
- dfeet
- gaphor
- giara
- gnome-feeds
- gnome-keysign
- gnome-photos
- gnome-secrets
- gnome.accerciser
- gnome.gnome-tweaks
- gpodder
- gtg
- guake
- hamster
- input-remapper
- kazam
- kupfer
- lutris
- lutris-free
- lutris-unwrapped
- mcomix
- meld
- minigalaxy
- mpdris2
- onboard
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- pick-colour-picker
- piper
- pitivi
- printrun
- protonvpn-gui
- python310Packages.dogtail
- python39Packages.dogtail
- rabbitvcs
- rednotebook
- sc-controller
- solfege
- sonata
- sublime-music
- terminator
- trackma
- trackma-curses
- trackma-gtk
- trackma-qt
- virt-manager
- wike
- xfce.catfish
- xsser
- zim

###### Description of changes

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208268
base-commit: ad561041e143862cf1027f6b9ee80945f15b522e
