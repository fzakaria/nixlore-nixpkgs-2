From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gjs: 1.66.2 -> 1.68.0
Date: Tue, 23 Mar 2021 08:01:53 +0000
Message-ID: <117323.c804700113@nixpkgs.nixlore.dev>
In-Reply-To: <117323@nixpkgs.nixlore.dev>
References: <117323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117323#issuecomment-804700113
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117323` at a9275abd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- libsForQt512.discover
- libsForQt514.discover

  3 packages failed to build:

- giara <https://gist.github.com/42bb96df804b38a46eb3e6629421ab52>
- gnome3.sushi <https://gist.github.com/cbf9340c51ae7653c7cd2a8bc02dc3bb>
- pantheon.appcenter <https://gist.github.com/13d983c492a1dc74b0be64b26f2a5560>

  5 packages skipped due to time constraints:

- adapta-gtk-theme
- apostrophe
- gnome-builder
- rpm-ostree
- vala-language-server

  55 packages built successfully:

- caerbannog
- calls
- chrome-gnome-shell
- epiphany (gnome3.epiphany)
- feeds
- flatpak
- flatpak-builder
- gjs (gnome3.gjs)
- glade (gnome3.glade)
- gnome-passwordsafe
- gnome-tour
- gnome-usage (gnome3.gnome-usage)
- gnome3.anjuta
- gnome3.geary
- gnome3.gnome-calendar
- gnome3.gnome-characters
- gnome3.gnome-clocks
- gnome3.gnome-contacts
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-initial-setup
- gnome3.gnome-maps
- gnome3.gnome-screenshot
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-software
- gnome3.gnome-sound-recorder
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gnome-weather
- gnome3.gpaste
- gnome3.polari
- gnome3.pomodoro
- gnome3.seahorse
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gtkpod
- haskellPackages.gi-ostree
- kgx
- libhandy
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- lollypop
- malcontent-ui
- metadata-cleaner
- minishift
- ostree
- pantheon.elementary-greeter
- pantheon.elementary-onboarding
- pantheon.elementary-session-settings
- pantheon.sideload
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- portfolio-filemanager
- tangram
- xdg-desktop-portal
- xdg-desktop-portal-gtk

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/gjs/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117323` at a9275abd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- libsForQt512.discover
- libsForQt514.discover

  1 package failed to build:

- pantheon.appcenter <https://gist.github.com/56d4c9f6c2ca7313c663a487723ddf89>

  8 packages skipped due to time constraints:

- adapta-gtk-theme
- apostrophe
- gnome-builder
- gnome3.geary
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- newsflash
- rpm-ostree
- vala-language-server

  60 packages built successfully:

- caerbannog
- calls
- chrome-gnome-shell
- epiphany (gnome3.epiphany)
- feeds
- flatpak
- flatpak-builder
- giara
- gjs (gnome3.gjs)
- glade (gnome3.glade)
- gnome-passwordsafe
- gnome-tour
- gnome-usage (gnome3.gnome-usage)
- gnome3.anjuta
- gnome3.gnome-calendar
- gnome3.gnome-characters
- gnome3.gnome-clocks
- gnome3.gnome-contacts
- gnome3.gnome-initial-setup
- gnome3.gnome-maps
- gnome3.gnome-screenshot
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-software
- gnome3.gnome-sound-recorder
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gnome-weather
- gnome3.gpaste
- gnome3.polari
- gnome3.pomodoro
- gnome3.seahorse
- gnome3.sushi
- gnomeExtensions.drop-down-terminal
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gtkpod
- haskellPackages.gi-ostree
- kgx
- libhandy
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- lollypop
- malcontent-ui
- metadata-cleaner
- minishift
- ostree
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-onboarding
- pantheon.elementary-session-settings
- pantheon.sideload
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators
- pika-backup
- portfolio-filemanager
- tangram
- tootle
- xdg-desktop-portal
- xdg-desktop-portal-gtk

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/gjs/default.nix:2:3:
```
  |
2 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
