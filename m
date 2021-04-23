From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liburing: fix build on 32-bit ARM
Date: Fri, 23 Apr 2021 21:50:18 +0000
Message-ID: <120454.c825942931@nixpkgs.nixlore.dev>
In-Reply-To: <120454@nixpkgs.nixlore.dev>
References: <120454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120454#issuecomment-825942931
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120454` at 261b8a48 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- libsForQt512.elisa
- libsForQt512.kdenetwork-filesharing
- libsForQt512.kdenlive
- libsForQt512.kio-extras
- libsForQt514.elisa
- libsForQt514.kdenlive
- obs-ndi
- python38Packages.rl-coach
- ...

  107 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- almanah
- autofs5
- bubblemail
- calls
- chrome-gnome-shell
- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-screensaver
- ...

  22 packages built successfully:

- enum4linux
- enum4linux-ng
- evolution-data-server (gnome3.evolution-data-server ,gnome3.evolution_data_server)
- ffmpeg-full
- gnome-online-accounts (gnome3.gnome-online-accounts ,gnome3.gnome_online_accounts)
- gvfs (gnome2.gvfs)
- gnome3.cheese
- gnome3.gnome-user-share
- grilo-plugins (gnome3.grilo-plugins)
- gnome3.gvfs
- libgdata (gnome3.libgdata)
- gnome3.nautilus
- gnome3.totem
- tracker-miners (gnome3.tracker-miners)
- libsForQt5.kdenetwork-filesharing (libsForQt515.kdenetwork-filesharing ,plasma5Packages.kdenetwork-filesharing)
- libsForQt514.kdenetwork-filesharing
- liburing
- libvlc
- python38Packages.pysmbc
- python39Packages.pysmbc
- samba (samba4)
- smbnetfs

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/liburing/default.nix:58:5:
```
   |
58 |     license     = licenses.lgpl21;
   |     ^
```
--------

Result of `nixpkgs-review pr 120454` at 261b8a48 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- libsForQt512.elisa
- libsForQt512.kdenetwork-filesharing
- libsForQt512.kdenlive
- libsForQt512.kio-extras
- libsForQt512.soundkonverter
- libsForQt514.elisa
- libsForQt514.kdenlive
- python38Packages.rl-coach
- ...

  95 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- autofs5
- calls
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- clementine
- clementineUnfree
- dropbox-cli
- ...

  65 packages built successfully:

- almanah
- bubblemail
- chrome-gnome-shell
- cinnamon.cinnamon-control-center
- enum4linux
- enum4linux-ng
- evolution
- evolution-data-server (gnome3.evolution-data-server ,gnome3.evolution_data_server)
- evolution-ews
- evolutionWithPlugins
- ffmpeg-full
- folks (gnome3.folks)
- gfbgraph (gnome3.gfbgraph)
- gnome-online-accounts (gnome3.gnome-online-accounts ,gnome3.gnome_online_accounts)
- gvfs (gnome2.gvfs)
- gnome3.cheese
- gnome3.file-roller
- gnome3.gnome-initial-setup
- gnome3.gnome-maps
- gnome3.gnome-music
- gnome3.gnome-online-miners
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gnome-user-share
- grilo-plugins (gnome3.grilo-plugins)
- libgdata (gnome3.libgdata)
- libzapojit (gnome3.libzapojit)
- gnome3.nautilus
- gnome3.nautilus-python
- gnome3.totem
- tracker-miners (gnome3.tracker-miners)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- kgx
- libsForQt5.kdenetwork-filesharing (libsForQt515.kdenetwork-filesharing ,plasma5Packages.kdenetwork-filesharing)
- libsForQt514.kdenetwork-filesharing
- liburing
- mailnagWithPlugins
- manim
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- php73Extensions.smbclient
- php74Extensions.smbclient
- php80Extensions.smbclient
- printrun
- python38Packages.gym
- python38Packages.moderngl-window
- python38Packages.pydub
- python38Packages.pyglet
- python38Packages.pysmbc
- python38Packages.pytmx
- python39Packages.gym
- python39Packages.moderngl-window
- python39Packages.pyglet
- python39Packages.pysmbc
- python39Packages.pytmx
- rabbitvcs
- samba (samba4)
- smbnetfs
- system-config-printer

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/liburing/default.nix:58:5:
```
   |
58 |     license     = licenses.lgpl21;
   |     ^
```
