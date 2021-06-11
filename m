From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libproxy: Make JavaScript optional
Date: Fri, 11 Jun 2021 04:52:39 +0000
Message-ID: <126558.c859262995@nixpkgs.nixlore.dev>
In-Reply-To: <126558@nixpkgs.nixlore.dev>
References: <126558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126558#issuecomment-859262995
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126558` at 141d04c2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  2 packages failed to build:

- guitarix <https://gist.github.com/bb0ec2a14c3c07ff07ce5847f89aeeb2>
- libsForQt514.discover <https://gist.github.com/9e2af723662258671b6d36eb24164009>

  199 packages skipped due to time constraints:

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

  77 packages built successfully:

- clight
- dino
- flatpak
- flatpak-builder
- fondo
- gajim
- gammastep
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome.gnome-clocks
- gnome.gnome-disk-utility
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.gnome-weather
- gnome.gpaste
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
- libsForQt5.discover (libsForQt515.discover ,plasma5Packages.discover)
- lollypop
- malcontent-ui
- megatools
- minishift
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
- pantheon.elementary-files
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
- viking
- xdg-desktop-portal
- xdg-desktop-portal-gtk
- xfce.xfce4-screenshooter

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126558` at 141d04c2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- googleearth-pro

  1 package failed to build:

- glimpsePlugins.texturize <https://gist.github.com/4ae27b55c7bce088efd96df5f5a9ee21>

  270 packages skipped due to time constraints:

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

  81 packages built successfully:

- clight
- flatpak
- fondo
- gajim
- gammastep
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- glimpse (glimpsePlugins.gimp)
- glimpsePlugins.exposureBlend
- glimpsePlugins.farbfeld
- glimpsePlugins.fourier
- glimpsePlugins.gap
- glimpsePlugins.gimplensfun
- glimpsePlugins.lightning
- glimpsePlugins.lqrPlugin
- glimpsePlugins.resynthesizer
- glimpsePlugins.waveletSharpen
- gnome.gnome-clocks
- gnome.gnome-settings-daemon (gnome.gnome_settings_daemon)
- gnome.gnome-weather
- gnome.mutter
- gnome.mutter334 (pantheon.mutter)
- networkmanagerapplet (gnome.networkmanagerapplet)
- gnomeExtensions.system-monitor
- googleearth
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
- malcontent-ui
- megatools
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
- mopidy-spotify-tunigo
- mopidy-subidy
- mopidy-tunein
- mopidy-youtube
- olifant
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
- redshift-wlr
- tootle
- xdg-desktop-portal
- xfce.xfce4-screenshooter

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libproxy/default.nix:70:5:
```
   |
70 |     license = licenses.lgpl21;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libproxy/default.nix:68:3:
```
   |
68 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
