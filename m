From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_68: fix cross eval
Date: Fri, 09 Jul 2021 14:08:56 +0000
Message-ID: <129737.c877216877@nixpkgs.nixlore.dev>
In-Reply-To: <129737@nixpkgs.nixlore.dev>
References: <129737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129737#issuecomment-877216877
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129737` at fb37cac1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  1 package failed to build:

- couchdb3 <https://gist.github.com/9cecef495f5f7057ee5e6d1dbc563600>

  223 packages skipped due to time constraints:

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

  68 packages built successfully:

- clight
- flatpak
- fondo
- gajim
- gammastep
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-clocks
- gnome.gnome-disk-utility
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.gnome-weather
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- networkmanagerapplet (gnome.networkmanagerapplet)
- gsignond
- gsignondPlugins.lastfm
- gsignondPlugins.mail
- gsignondPlugins.oauth
- gsignondPlugins.sasl
- haskellPackages.gi-ostree
- hexchat
- libproxy
- libquvi
- lollypop
- megatools
- monitor
- mopidy-iris
- mopidy-local
- mopidy-mopify
- mopidy-mpd
- mopidy-mpris
- mopidy-musicbox-webclient
- mopidy-podcast
- mopidy-scrobbler
- mopidy-somafm
- mopidy-soundcloud
- mopidy-subidy
- mopidy-tunein
- mopidy-youtube
- ostree
- pantheon.appcenter
- pantheon.contractor
- pantheon.elementary-dpms-helper
- pantheon.elementary-settings-daemon
- pantheon.gala
- pantheon.pantheon-agent-geoclue2
- pantheon.sideload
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
- qutebrowser
- quvi
- redshift
- redshift-plasma-applet
- redshift-wlr
- spidermonkey_68
- xfce.xfce4-screenshooter

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129737` at fb37cac1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- googleearth-pro

  356 packages skipped due to time constraints:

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

  9 packages built successfully:

- couchdb3
- eid-mw
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- googleearth
- hexchat
- libproxy
- libquvi
- mediatomb
- spidermonkey_68

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/interpreters/spidermonkey/68.nix:97:5:
```
   |
97 |     license = licenses.gpl2; # TODO: MPL/GPL/LGPL tri-license.
   |     ^
```
