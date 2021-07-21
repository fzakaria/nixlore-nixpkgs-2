From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpnc-scripts: add missing dependency iproute2
Date: Wed, 21 Jul 2021 21:08:11 +0000
Message-ID: <130941.c884500783@nixpkgs.nixlore.dev>
In-Reply-To: <130941@nixpkgs.nixlore.dev>
References: <130941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130941#issuecomment-884500783
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130941` at 45e376fa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- googleearth-pro

  469 packages skipped due to time constraints:

- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- appgate-sdp
- arc-theme
- areca
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- ...

  11 packages built successfully:

- connman
- connman-gtk
- connman-ncurses
- connmanFull
- connman_dmenu
- networkmanager-openconnect (gnome.networkmanager-openconnect)
- networkmanager
- openconnect (openconnect_gnutls)
- openconnect_head
- openconnect_openssl
- vpnc-scripts

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/vpnc-scripts/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 130941` at 45e376fa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  352 packages skipped due to time constraints:

- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- balsa
- ...

  50 packages built successfully:

- appgate-sdp
- connman
- connman-gtk
- flatpak
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- globalprotect-openconnect
- gnome-network-displays
- gnome.gnome-clocks
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.mutter334 (pantheon.mutter)
- networkmanager-fortisslvpn (gnome.networkmanager-fortisslvpn)
- networkmanager-iodine (gnome.networkmanager-iodine)
- networkmanager-openconnect (gnome.networkmanager-openconnect)
- networkmanager-vpnc (gnome.networkmanager-vpnc)
- networkmanagerapplet (gnome.networkmanagerapplet)
- libnma
- libproxy
- libquvi
- libsForQt5.kdelibs4support (libsForQt515.kdelibs4support ,plasma5Packages.kdelibs4support)
- libsForQt5.networkmanager-qt (libsForQt515.networkmanager-qt ,plasma5Packages.networkmanager-qt)
- libsForQt514.kdelibs4support
- networkmanager
- networkmanager_dmenu
- nm-tray
- openconnect (openconnect_gnutls)
- openconnect_head
- openconnect_openssl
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
- python39Packages.python-dbusmock
- rofi-vpn
- semantik
- sublime-music
- vpnc-scripts

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/vpnc-scripts/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
