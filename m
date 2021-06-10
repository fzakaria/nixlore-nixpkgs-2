From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcp: Update config.guess in bundled BIND source tree
Date: Thu, 10 Jun 2021 04:03:34 +0000
Message-ID: <126434.c858280629@nixpkgs.nixlore.dev>
In-Reply-To: <126434@nixpkgs.nixlore.dev>
References: <126434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126434#issuecomment-858280629
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126434` at e4ef2290 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  340 packages skipped due to time constraints:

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
- dhcp
- flatpak
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome-network-displays
- gnome.gnome-clocks
- gnome.gnome-disk-utility
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.mutter334 (pantheon.mutter)
- networkmanager-vpnc (gnome.networkmanager-vpnc)
- networkmanagerapplet (gnome.networkmanagerapplet)
- libnma
- libproxy
- libquvi
- libsForQt5.alkimia (libsForQt515.alkimia ,plasma5Packages.alkimia)
- libsForQt5.kdelibs4support (libsForQt515.kdelibs4support ,plasma5Packages.kdelibs4support)
- libsForQt5.networkmanager-qt (libsForQt515.networkmanager-qt ,plasma5Packages.networkmanager-qt)
- libsForQt514.kdelibs4support
- networkmanager
- networkmanager_dmenu
- nm-tray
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
- python38Packages.python-dbusmock
- semantik
- sublime-music

--------

Result of `nixpkgs-review pr 126434` at e4ef2290 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- googleearth-pro

  466 packages skipped due to time constraints:

- Sylk
- adapta-gtk-theme
- almanah
- altair
- anki-bin
- apostrophe
- appimage-run
- apple-music-electron
- arc-theme
- areca
- ...

  41 packages built successfully:

- appgate-sdp
- dhcp
- flatpak
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome-network-displays
- gnome.gnome-clocks
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.mutter334 (pantheon.mutter)
- networkmanagerapplet (gnome.networkmanagerapplet)
- googleearth
- libnma
- libproxy
- libquvi
- libsForQt5.kdelibs4support (libsForQt515.kdelibs4support ,plasma5Packages.kdelibs4support)
- libsForQt5.networkmanager-qt (libsForQt515.networkmanager-qt ,plasma5Packages.networkmanager-qt)
- libsForQt514.kdelibs4support
- networkmanager
- networkmanager098
- networkmanager_dmenu
- nm-tray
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
- python38Packages.python-dbusmock
- semantik
- sublime-music

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/file' doesn't match anything in file 'configure'
Near pkgs/tools/networking/dhcp/default.nix:80:0:
```
   |
80 |     description = "Dynamic Host Configuration Protocol (DHCP) tools";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/dhcp/default.nix:79:3:
```
   |
79 |   meta = with lib; {
   |   ^
```
