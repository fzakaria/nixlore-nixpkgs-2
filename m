From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv-4: 4.3.0 -> 4.5.2
Date: Sun, 11 Apr 2021 23:21:47 +0000
Message-ID: <119193.c817391007@nixpkgs.nixlore.dev>
In-Reply-To: <119193@nixpkgs.nixlore.dev>
References: <119193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119193#issuecomment-817391007
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119193` at acbe5c40 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- gtkd
- libsForQt5.openbr
- libsForQt512.dragon
- libsForQt512.kamoso
- libsForQt512.kdenlive
- libsForQt512.openbr
- libsForQt514.kdenlive
- ...

  276 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- almanah
- apostrophe
- aravis
- astroid
- balsa
- banking
- bookworm
- bubblemail
- ...

  33 packages built successfully:

- audio-recorder
- baresip
- brasero
- brasero-original
- byzanz
- enlightenment.rage
- evince (gnome3.evince)
- farstream
- faust2jack
- frei0r
- gmrender-resurrect
- gnome-network-displays
- gscrabble
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gst_all_1.gst-vaapi
- libsForQt5.kamoso (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt512.phonon-backend-gstreamer
- libsForQt514.kamoso
- libsForQt514.phonon-backend-gstreamer
- mailnag
- opencv (opencv4)
- pantheon.elementary-camera
- pantheon.elementary-videos
- parlatype
- pithos
- pitivi
- qt-video-wlr
- qutebrowser
- sound-juicer
- xfce.parole

  3 suggestions:

- warning: unused-argument

Unused argument: `blas`.
Near pkgs/development/libraries/opencv/4.x.nix:32:3:
```
   |
32 | , blas
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/opencv/4.x.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `lapack`.
Near pkgs/development/libraries/opencv/4.x.nix:33:3:
```
   |
33 | , lapack
   |   ^
```
--------

Result of `nixpkgs-review pr 119193` at acbe5c40 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- libsForQt5.openbr
- libsForQt512.dragon
- libsForQt512.kamoso
- libsForQt512.kdenlive
- libsForQt512.openbr
- libsForQt512.soundkonverter
- libsForQt514.kdenlive
- ...

  308 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- almanah
- apostrophe
- aravis
- areca
- astroid
- audio-recorder
- aws-workspaces
- azureus
- ...

  57 packages built successfully:

- brasero
- brasero-original
- byzanz
- enlightenment.rage
- farstream
- faust2jack
- frei0r
- gajim
- gmrender-resurrect
- gnome-network-displays
- gscrabble
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gst_all_1.gst-vaapi
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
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
- opencv (opencv4)
- pantheon.elementary-camera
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
- pidgin-skypeweb
- pidgin-window-merge
- pidgin-xmpp-receipts
- pithos
- purple-discord
- purple-hangouts
- purple-lurch
- purple-matrix
- purple-slack
- purple-xmpp-http-upload
- qt-video-wlr
- qutebrowser
- skype4pidgin
- telepathy-farstream
- telepathy-haze
- toxprpl
- yaxg

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/libraries/opencv/4.x.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `lapack`.
Near pkgs/development/libraries/opencv/4.x.nix:33:3:
```
   |
33 | , lapack
   |   ^
```
- warning: unused-argument

Unused argument: `blas`.
Near pkgs/development/libraries/opencv/4.x.nix:32:3:
```
   |
32 | , blas
   |   ^
```
