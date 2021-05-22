From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: disable more logging
Date: Sat, 22 May 2021 08:00:16 +0000
Message-ID: <123979.c846371654@nixpkgs.nixlore.dev>
In-Reply-To: <123979@nixpkgs.nixlore.dev>
References: <123979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123979#issuecomment-846371654
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123979` at bf216337 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  129 packages marked as broken and skipped:

- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- gnome.gnome-documents
- googleearth-pro
- libsForQt512.akonadi-calendar
- libsForQt512.akonadiconsole
- libsForQt512.alkimia
- libsForQt512.baloo-widgets
- ...

  461 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- arc-theme
- areca
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- aws-workspaces
- ...

  51 packages built successfully:

- appgate-sdp
- flatpak
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-clocks
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- networkmanager-fortisslvpn (gnome.networkmanager-fortisslvpn)
- networkmanagerapplet (gnome.networkmanagerapplet)
- googleearth
- libnma
- libproxy
- libquvi
- libsForQt5.akonadi-calendar (libsForQt515.akonadi-calendar ,plasma5Packages.akonadi-calendar)
- libsForQt5.baloo-widgets (libsForQt515.baloo-widgets ,plasma5Packages.baloo-widgets)
- libsForQt5.calendarsupport (libsForQt515.calendarsupport ,plasma5Packages.calendarsupport)
- libsForQt5.kalarmcal (libsForQt515.kalarmcal ,plasma5Packages.kalarmcal)
- libsForQt5.kcalutils (libsForQt515.kcalutils ,plasma5Packages.kcalutils)
- libsForQt5.kdelibs4support (libsForQt515.kdelibs4support ,plasma5Packages.kdelibs4support)
- libsForQt5.kscreenlocker (libsForQt515.kscreenlocker ,plasma5Packages.kscreenlocker)
- libsForQt5.ktnef (libsForQt515.ktnef ,plasma5Packages.ktnef)
- libsForQt5.libkdegames (libsForQt515.libkdegames ,plasma5Packages.libkdegames)
- libsForQt514.baloo-widgets
- libsForQt514.kcalutils
- libsForQt514.kdelibs4support
- libsForQt514.ktnef
- libsForQt514.libkdegames
- networkmanager
- networkmanager_dmenu
- ostree
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.gala
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.wingpanel
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- phoc
- python38Packages.python-dbusmock
- semantik
- sublime-music

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/networking/networkmanager/default.nix:1:63:
```
  |
1 | { lib, stdenv, fetchurl, substituteAll, intltool, pkg-config, fetchpatch, dbus
  |                                                               ^
```
--------

Result of `nixpkgs-review pr 123979` at bf216337 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  123 packages marked as broken and skipped:

- gnome.gnome-documents
- libsForQt512.akonadi-calendar
- libsForQt512.akonadiconsole
- libsForQt512.alkimia
- libsForQt512.baloo-widgets
- libsForQt512.bomber
- libsForQt512.bovo
- libsForQt512.calendarsupport
- libsForQt512.discover
- libsForQt512.dolphin
- ...

  389 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- balsa
- bibata-cursors
- ...

  50 packages built successfully:

- appgate-sdp
- flatpak
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome-network-displays
- gnome.gnome-clocks
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- networkmanagerapplet (gnome.networkmanagerapplet)
- libnma
- libproxy
- libquvi
- libsForQt5.akonadi-calendar (libsForQt515.akonadi-calendar ,plasma5Packages.akonadi-calendar)
- libsForQt5.baloo-widgets (libsForQt515.baloo-widgets ,plasma5Packages.baloo-widgets)
- libsForQt5.calendarsupport (libsForQt515.calendarsupport ,plasma5Packages.calendarsupport)
- libsForQt5.kalarmcal (libsForQt515.kalarmcal ,plasma5Packages.kalarmcal)
- libsForQt5.kcalutils (libsForQt515.kcalutils ,plasma5Packages.kcalutils)
- libsForQt5.kdelibs4support (libsForQt515.kdelibs4support ,plasma5Packages.kdelibs4support)
- libsForQt5.kscreenlocker (libsForQt515.kscreenlocker ,plasma5Packages.kscreenlocker)
- libsForQt5.ktnef (libsForQt515.ktnef ,plasma5Packages.ktnef)
- libsForQt5.libkdegames (libsForQt515.libkdegames ,plasma5Packages.libkdegames)
- libsForQt514.baloo-widgets
- libsForQt514.kcalutils
- libsForQt514.kdelibs4support
- libsForQt514.ktnef
- libsForQt514.libkdegames
- networkmanager
- networkmanager_dmenu
- ostree
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.gala
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.wingpanel
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- phoc
- python38Packages.python-dbusmock
- semantik
- sublime-music
