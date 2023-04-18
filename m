From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cldr-annotations: 42.0 -> 43.0
Date: Tue, 18 Apr 2023 15:30:15 +0000
Message-ID: <226877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226877
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Description of changes

https://cldr.unicode.org/index/downloads/cldr-43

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

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.pythonefl
- python311Packages.pythonefl.dist

  77 packages built:

- adapta-gtk-theme
- budgie.budgie-control-center
- budgie.budgie-control-center.debug
- budgie.budgie-desktop
- budgie.budgie-gsettings-overrides
- cinnamon.cinnamon-gsettings-overrides
- cldr-annotations
- emacsPackages.ac-mozc
- emacsPackages.mozc
- emacsPackages.mozc-cand-posframe
- emacsPackages.mozc-im
- emacsPackages.mozc-popup
- emacsPackages.mozc-temp
- enlightenment.econnman
- enlightenment.ecrire
- enlightenment.efl
- enlightenment.enlightenment
- enlightenment.ephoto
- enlightenment.evisum
- enlightenment.rage
- enlightenment.terminology
- gnome-browser-connector
- gnome.gnome-control-center
- gnome.gnome-control-center.debug
- gnome.gnome-flashback
- gnome.gnome-session
- gnome.gnome-session.debug
- gnome.gnome-session.sessions
- gnome.gnome-shell
- gnome.gnome-shell.debug
- gnome.gnome-shell.devdoc
- gnome.gnome-terminal
- gnome.gnome-tweaks
- gnome.nixos-gsettings-overrides
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.gsconnect.installedTests
- gnomeExtensions.system-monitor
- ibus
- ibus-engines.anthy
- ibus-engines.hangul
- ibus-engines.kkc
- ibus-engines.libpinyin
- ibus-engines.libthai
- ibus-engines.m17n
- ibus-engines.mozc
- ibus-engines.rime
- ibus-engines.table
- ibus-engines.table-chinese
- ibus-engines.table-others
- ibus-engines.typing-booster
- ibus-engines.typing-booster-unwrapped
- ibus-engines.uniemoji
- ibus-qt
- ibus-with-plugins
- ibus.dev
- ibus.installedTests
- libsForQt5.kdeplasma-addons
- libsForQt5.plasma-desktop
- mlterm
- mojave-gtk-theme
- openbangla-keyboard
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-with-indicators
- phosh
- phosh-mobile-settings
- polychromatic
- python310Packages.pythonefl
- python310Packages.pythonefl.dist
- snippetpixie
- vimix-gtk-themes
- whitesur-gtk-theme

---
GitHub: https://github.com/NixOS/nixpkgs/pull/226877
base-commit: 0a187c56e3a87f5fec8922ba2cdd1f761e360105
