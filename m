From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] gupnp: apply the patch for CVE-2021-33516
Date: Sat, 05 Jun 2021 22:22:43 +0000
Message-ID: <125851.c855303703@nixpkgs.nixlore.dev>
In-Reply-To: <125851@nixpkgs.nixlore.dev>
References: <125851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125851#issuecomment-855303703
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125851` at 2ab1f8de run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- ib-controller
- odpdown
- termplay
- yaxg

  335 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- aravis
- areca
- astroid
- audio-recorder
- authenticator
- aws-workspaces
- azureus
- ...

  15 packages built successfully:

- dleyna-connector-dbus
- dleyna-core
- dleyna-renderer
- dleyna-server
- farstream
- gajim
- gnome.rygel
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gupnp
- gupnp-igd
- gupnp-tools
- libnice
- mate.caja-extensions
- mate.caja-with-extensions

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/gupnp/default.nix:33:5:
```
   |
33 |     (fetchpatch {
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gupnp/default.nix:75:3:
```
   |
75 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 125851` at 2ab1f8de run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- gtkd
- ib-controller
- odpdown
- pulseeffects-legacy
- pulseeffects-pw
- termplay
- tilix
- yaxg

  200 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- aravis
- astroid
- balsa
- bookworm
- bubblemail
- calls
- cawbird
- ...

  93 packages built successfully:

- audio-recorder
- baresip
- brasero
- brasero-original
- byzanz
- dleyna-connector-dbus
- dleyna-core
- dleyna-renderer
- dleyna-server
- enlightenment.rage
- evince (gnome.evince)
- farstream
- fcitx5-gtk
- fcitx5-with-addons
- gajim
- gcompris
- gmrender-resurrect
- gnome-network-displays
- gnome.gnome-chess
- gnome.gnome-sound-recorder
- gscrabble
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gst_all_1.gst-vaapi
- gtk4
- gupnp
- gupnp-igd
- gupnp-tools
- kooha
- libadwaita
- libnice
- libsForQt5.kamoso (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt512.phonon-backend-gstreamer
- libsForQt514.kamoso
- libsForQt514.phonon-backend-gstreamer
- lollypop
- mailnag
- mate.caja-extensions
- megapixels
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
- notejot
- pantheon.elementary-camera
- pantheon.elementary-videos
- parlatype
- picard
- pidgin
- pidgin-carbons
- pidgin-latex
- pidgin-mra
- pidgin-msn-pecan
- pidgin-opensteamworks
- pidgin-osd
- pidgin-otr
- pidgin-sipe
- pidgin-skypeweb
- pidgin-window-merge
- pidgin-xmpp-receipts
- pithos
- pitivi
- purple-discord
- purple-facebook
- purple-hangouts
- purple-lurch
- purple-matrix
- purple-plugin-pack
- purple-slack
- purple-vk-plugin
- purple-xmpp-http-upload
- qt-video-wlr
- qutebrowser
- recapp
- run-scaled
- skype4pidgin
- sound-juicer
- telepathy-farstream
- telepathy-haze
- toxprpl
- xfce.parole
- xpra
