From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] webkitgtk: 2.34.1 -> 2.34.3
Date: Tue, 21 Dec 2021 18:56:36 +0000
Message-ID: <151619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151619
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://webkitgtk.org/2021/12/20/webkitgtk2.34.3-released.html
https://webkitgtk.org/security/WSA-2021-0007.html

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
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- gnome.gnome-documents
- xmonad_log_applet

  24 packages failed to build:

- citrix_workspace
- citrix_workspace_20_04_0
- citrix_workspace_20_06_0
- citrix_workspace_20_09_0
- citrix_workspace_20_10_0
- citrix_workspace_20_12_0
- citrix_workspace_21_01_0
- citrix_workspace_21_03_0
- citrix_workspace_21_06_0
- citrix_workspace_21_08_0
- gnome.yelp
- gnucash
- mate.mate-user-guide
- onboard
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- quodlibet-full
- webkitgtk_4_1
- xiphos

  187 packages built:

- ChowKick
- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- astroid
- aws-workspaces
- balsa
- bespokesynth
- birdfont
- bookworm
- bubblemail
- calls
- chatty
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.pix
- cinnamon.xreader
- claws-mail
- cog
- dbeaver
- dropbox-cli
- eclipse-mat
- eclipses.eclipse-committers
- eclipses.eclipse-cpp
- eclipses.eclipse-java
- eclipses.eclipse-jee
- eclipses.eclipse-modeling
- eclipses.eclipse-platform
- eclipses.eclipse-rcp
- eclipses.eclipse-scala-sdk
- eclipses.eclipse-sdk
- elementary-planner
- empathy
- eolie
- ephemeral
- epiphany
- evolution
- evolution-data-server
- evolution-ews
- evolutionWithPlugins
- feedreader
- foliate
- folks
- font-manager
- formiko
- gfbgraph
- giara
- glade
- gnome-builder
- gnome-feeds
- gnome-inform7
- gnome-online-accounts
- gnome-photos
- gnome-recipes
- gnome.cheese
- gnome.devhelp
- gnome.file-roller
- gnome.geary
- gnome.gnome-applets
- gnome.gnome-books
- gnome.gnome-boxes
- gnome.gnome-calendar
- gnome.gnome-contacts
- gnome.gnome-control-center
- gnome.gnome-flashback
- gnome.gnome-initial-setup
- gnome.gnome-maps
- gnome.gnome-music
- gnome.gnome-notes
- gnome.gnome-online-miners
- gnome.gnome-panel
- gnome.gnome-session
- gnome.gnome-shell
- gnome.gnome-terminal
- gnome.gnome-todo
- gnome.gnome-tweaks
- gnome.gnome-user-share
- gnome.gvfs
- gnome.nautilus
- gnome.nautilus-python
- gnome.polari
- gnome.sushi
- gnome.totem
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gnunet-gtk
- gnvim
- gnvim-unwrapped
- grilo-plugins
- gthumb
- jami-client-gnome
- kgx
- kicad
- kicad-small
- kicad-unstable
- kicad-unstable-small
- kotatogram-desktop
- libgdata
- libgepub
- libzapojit
- liferea
- lispPackages.cl-webkit2
- lispPackages.nyxt
- loxodo
- luakit
- lutris
- lutris-free
- lutris-unwrapped
- mailnagWithPlugins
- marker
- mate.atril
- mavproxy
- meteo
- midori
- midori-unwrapped
- mmex
- nasc
- newsflash
- notes-up
- nyxt
- osmo
- pantheon.elementary-calendar
- pantheon.elementary-capnet-assist
- pantheon.elementary-code
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-mail
- pantheon.elementary-photos
- pantheon.elementary-tasks
- pantheon.epiphany
- pantheon.file-roller
- pantheon.file-roller-contract
- pantheon.switchboard-plug-onlineaccounts
- pantheon.wingpanel-indicator-datetime
- pdfpc
- phosh
- playonlinux
- poedit
- portfolio
- printrun
- protonvpn-gui
- python38Packages.humblewx
- python38Packages.kicad
- python38Packages.wxPython_4_0
- python38Packages.wxPython_4_1
- python39Packages.humblewx
- python39Packages.kicad
- python39Packages.wxPython_4_0
- python39Packages.wxPython_4_1
- pytrainer
- quisk
- quodlibet
- quodlibet-without-gst-plugins
- quodlibet-xine
- quodlibet-xine-full
- rednotebook
- remmina
- rymcast
- setzer
- shotwell
- skytemple
- sparkleshare
- surf
- surf-display
- synology-drive
- tangram
- tdesktop
- thiefmd
- timeline
- tonelib-zoom
- tracker-miners
- tunefish
- ulauncher
- vala-language-server
- vimb
- vimb-unwrapped
- vimix-gtk-themes
- vocal
- webkit2-sharp
- webkitgtk
- whatsapp-for-linux
- whitesur-gtk-theme
- wike

---
GitHub: https://github.com/NixOS/nixpkgs/pull/151619
base-commit: b20c78750e0b0365378b7f221811ff55e33ce60a
