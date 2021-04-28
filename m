From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gupnp-igd: disable tests
Date: Wed, 28 Apr 2021 17:26:48 +0000
Message-ID: <121051.c828638509@nixpkgs.nixlore.dev>
In-Reply-To: <121051@nixpkgs.nixlore.dev>
References: <121051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121051#issuecomment-828638509
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121051` at ef454c43 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- gtkd
- libsForQt512.dragon
- libsForQt512.kamoso
- libsForQt512.kdenlive
- libsForQt512.phonon-backend-gstreamer
- libsForQt514.kdenlive
- odpdown
- ...

  1 package failed to build:

- ib-controller <https://gist.github.com/aa23186c9c3138b54cf782946b0c06a9>

  190 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- astroid
- balsa
- banking
- bookworm
- bubblemail
- caerbannog
- calls
- ...

  82 packages built successfully:

- aravis
- audio-recorder
- baresip
- brasero
- brasero-original
- byzanz
- cawbird
- enlightenment.rage
- evince (gnome3.evince)
- farstream
- gajim
- gcompris
- gmrender-resurrect
- gnome-network-displays
- gscrabble
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gst_all_1.gst-vaapi
- gupnp-igd
- libnice
- libsForQt5.dragon (libsForQt515.dragon ,plasma5Packages.dragon)
- libsForQt5.kamoso (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt514.dragon
- libsForQt514.kamoso
- libsForQt514.phonon-backend-gstreamer
- mailnag
- mopidy-iris
- mopidy-local
- mopidy-mopify
- mopidy-mpd
- mopidy-mpris
- mopidy-musicbox-webclient
- mopidy-scrobbler
- mopidy-somafm
- mopidy-soundcloud
- mopidy-subidy
- mopidy-tunein
- mopidy-youtube
- pantheon.elementary-camera
- pantheon.elementary-music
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
- python38Packages.kivy
- python39Packages.kivy
- qt-video-wlr
- qutebrowser
- run-scaled
- skype4pidgin
- sound-juicer
- telegram-purple
- telepathy-farstream
- telepathy-haze
- toxprpl
- xfce.parole
- xpra
- yaxg

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gupnp-igd/default.nix:53:3:
```
   |
53 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121051` at ef454c43 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- libsForQt512.dragon
- libsForQt512.kamoso
- libsForQt512.kdenlive
- libsForQt512.phonon-backend-gstreamer
- libsForQt514.kdenlive
- odpdown
- openmodelica
- ...

  1 package failed to build:

- ib-controller <https://gist.github.com/8ec1cf19be3c424067b20a3ded6625e7>

  241 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- areca
- astroid
- aws-workspaces
- azureus
- balsa
- banking
- birdfont
- ...

  83 packages built successfully:

- aravis
- audio-recorder
- baresip
- brasero
- brasero-original
- byzanz
- cawbird
- enlightenment.rage
- evince (gnome3.evince)
- farstream
- gajim
- gcompris
- gmrender-resurrect
- gnome-network-displays
- gscrabble
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gst_all_1.gst-vaapi
- gupnp-igd
- libnice
- libsForQt5.dragon (libsForQt515.dragon ,plasma5Packages.dragon)
- libsForQt5.kamoso (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt514.dragon
- libsForQt514.kamoso
- libsForQt514.phonon-backend-gstreamer
- mailnag
- mopidy-iris
- mopidy-local
- mopidy-mopify
- mopidy-mpd
- mopidy-mpris
- mopidy-musicbox-webclient
- mopidy-scrobbler
- mopidy-somafm
- mopidy-soundcloud
- mopidy-spotify-tunigo
- mopidy-subidy
- mopidy-tunein
- mopidy-youtube
- pantheon.elementary-camera
- pantheon.elementary-music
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
- python38Packages.kivy
- python39Packages.kivy
- qt-video-wlr
- qutebrowser
- run-scaled
- skype4pidgin
- sound-juicer
- telegram-purple
- telepathy-farstream
- telepathy-haze
- toxprpl
- xfce.parole
- xpra
- yaxg

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/gupnp-igd/default.nix:53:3:
```
   |
53 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
