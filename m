From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgme: fix build on apple silicon
Date: Sun, 01 Aug 2021 06:36:20 +0000
Message-ID: <132272.c890462052@nixpkgs.nixlore.dev>
In-Reply-To: <132272@nixpkgs.nixlore.dev>
References: <132272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132272#issuecomment-890462052
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132272` at 9ab9a811 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- easyeffects
- gtkd
- odpdown
- pulseeffects-legacy
- termplay
- tilix
- zandronum

  3 packages failed to build:

- helvum <https://gist.github.com/0711ab551b9395068f6868285e8fc23e>
- ib-controller <https://gist.github.com/6f8cddf1749e82822e194905e0f843ac>
- zandronum-server <https://gist.github.com/1046359ab0c1233e6a77adf46b6c7cf5>

  207 packages skipped due to time constraints:

- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- aravis
- astroid
- balsa
- bookworm
- bubblemail
- calls
- ...

  91 packages built successfully:

- audio-recorder
- baresip
- brasero
- brasero-original
- byzanz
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
- kaidan
- kooha
- libadwaita
- libgme
- libsForQt5.kamoso (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt512.phonon-backend-gstreamer
- libsForQt514.kamoso
- libsForQt514.phonon-backend-gstreamer
- lollypop
- mailnag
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
- mousai
- notejot
- pantheon.elementary-camera
- pantheon.elementary-videos
- parlatype
- picard
- pidgin
- pidgin-carbons
- pidgin-indicator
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
- purple-mm-sms
- purple-plugin-pack
- purple-slack
- purple-vk-plugin
- purple-xmpp-http-upload
- qt-video-wlr
- qutebrowser
- qxmpp
- recapp
- run-scaled
- sound-juicer
- telegram-purple
- telepathy-farstream
- telepathy-haze
- toxprpl
- xfce.parole
- xpra
- yaxg

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/audio/libgme/default.nix:10:5:
```
   |
10 |     license = licenses.lgpl21;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132272` at 9ab9a811 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- odpdown
- termplay

  308 packages skipped due to time constraints:

- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- areca
- astroid
- authenticator
- aws-workspaces
- azureus
- balsa
- ...

  51 packages built successfully:

- aravis
- audio-recorder
- baresip
- brasero
- brasero-original
- byzanz
- enlightenment.rage
- evince (gnome.evince)
- farstream
- gcompris
- gmrender-resurrect
- gnome-network-displays
- gnome.gnome-sound-recorder
- gnome.rygel
- gscrabble
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gst_all_1.gst-vaapi
- gtk4
- kaidan
- libadwaita
- libgme
- libsForQt5.kamoso (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt512.phonon-backend-gstreamer
- libsForQt514.kamoso
- libsForQt514.phonon-backend-gstreamer
- lollypop
- mailnag
- pantheon.elementary-camera
- pantheon.elementary-music
- pantheon.elementary-videos
- parlatype
- pithos
- pitivi
- pragha
- python38Packages.kivy
- python39Packages.kivy
- qt-video-wlr
- qutebrowser
- qxmpp
- recapp
- shortwave
- sound-juicer
- transcribe
- vokoscreen-ng
- xfce.parole
- xpra
- zandronum
- zandronum-server

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/audio/libgme/default.nix:10:5:
```
   |
10 |     license = licenses.lgpl21;
   |     ^
```
