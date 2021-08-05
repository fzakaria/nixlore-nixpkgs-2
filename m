From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mobile-broadband-provider-info: 202001225 -> 20210805
Date: Thu, 05 Aug 2021 18:00:31 +0000
Message-ID: <132806.c893668928@nixpkgs.nixlore.dev>
In-Reply-To: <132806@nixpkgs.nixlore.dev>
References: <132806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132806#issuecomment-893668928
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132806` at a11c0fc7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  357 packages skipped due to time constraints:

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

  44 packages built successfully:

- appgate-sdp
- blueman
- coretoppings
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome-network-displays
- gnome.gnome-clocks
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- networkmanager-fortisslvpn (gnome.networkmanager-fortisslvpn)
- networkmanager-iodine (gnome.networkmanager-iodine)
- networkmanager-openconnect (gnome.networkmanager-openconnect)
- networkmanager-vpnc (gnome.networkmanager-vpnc)
- networkmanagerapplet (gnome.networkmanagerapplet)
- libnma
- libproxy
- libsForQt5.kdelibs4support (libsForQt515.kdelibs4support ,plasma5Packages.kdelibs4support)
- libsForQt5.networkmanager-qt (libsForQt515.networkmanager-qt ,plasma5Packages.networkmanager-qt)
- mobile-broadband-provider-info
- networkmanager
- networkmanager_dmenu
- ofono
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
- python39Packages.python-dbusmock
- redshift
- rofi-vpn
- sublime-music

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/misc/mobile-broadband-provider-info/default.nix:27:5:
```
   |
27 |     maintainers = [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 132806` at a11c0fc7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- googleearth-pro

  1 package failed to build:

- libsForQt512.networkmanager-qt <https://gist.github.com/08319a9ca346d463c91c824f1e989d9f>

  442 packages skipped due to time constraints:

- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- arc-theme
- areca
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- ...

  34 packages built successfully:

- appgate-sdp
- coretoppings
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-clocks
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- networkmanagerapplet (gnome.networkmanagerapplet)
- libnma
- libproxy
- libsForQt5.kdelibs4support (libsForQt515.kdelibs4support ,plasma5Packages.kdelibs4support)
- libsForQt5.networkmanager-qt (libsForQt515.networkmanager-qt ,plasma5Packages.networkmanager-qt)
- mobile-broadband-provider-info
- networkmanager
- networkmanager_dmenu
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.gala
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.wingpanel
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- python39Packages.python-dbusmock
- redshift
- rofi-vpn

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/misc/mobile-broadband-provider-info/default.nix:27:5:
```
   |
27 |     maintainers = [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
