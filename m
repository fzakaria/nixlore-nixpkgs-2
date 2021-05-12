From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.14.10 -> 1.14.12
Date: Wed, 12 May 2021 18:32:36 +0000
Message-ID: <122747.c840007733@nixpkgs.nixlore.dev>
In-Reply-To: <122747@nixpkgs.nixlore.dev>
References: <122747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122747#issuecomment-840007733
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122747` at 907d3482 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  124 packages marked as broken and skipped:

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

  399 packages skipped due to time constraints:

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

  42 packages built successfully:

- appgate-sdp
- clight
- flatpak
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-clocks
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.gnome-weather
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- networkmanager-iodine (gnome.networkmanager-iodine)
- networkmanagerapplet (gnome.networkmanagerapplet)
- libnma
- libproxy
- libsForQt5.kdelibs4support (libsForQt515.kdelibs4support ,plasma5Packages.kdelibs4support)
- libsForQt5.networkmanager-qt (libsForQt515.networkmanager-qt ,plasma5Packages.networkmanager-qt)
- libsForQt514.kdelibs4support
- modemmanager
- networkmanager
- networkmanager_dmenu
- ostree
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.gala
- pantheon.pantheon-agent-geoclue2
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
- redshift
- sublime-music

--------

Result of `nixpkgs-review pr 122747` at 907d3482 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  130 packages marked as broken and skipped:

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

  472 packages skipped due to time constraints:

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

  42 packages built successfully:

- appgate-sdp
- clight
- flatpak
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-clocks
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.gnome-weather
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- networkmanager-fortisslvpn (gnome.networkmanager-fortisslvpn)
- networkmanagerapplet (gnome.networkmanagerapplet)
- libnma
- libproxy
- libsForQt5.kdelibs4support (libsForQt515.kdelibs4support ,plasma5Packages.kdelibs4support)
- libsForQt5.networkmanager-qt (libsForQt515.networkmanager-qt ,plasma5Packages.networkmanager-qt)
- libsForQt514.kdelibs4support
- modemmanager
- networkmanager
- networkmanager_dmenu
- ostree
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.gala
- pantheon.pantheon-agent-geoclue2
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
- redshift
- sublime-music

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/modem-manager/default.nix:41:5:
```
   |
41 |     maintainers = [ ];
   |     ^
```
