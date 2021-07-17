From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtmpdump: support cross-compilation
Date: Sat, 17 Jul 2021 20:56:50 +0000
Message-ID: <130482.c881958988@nixpkgs.nixlore.dev>
In-Reply-To: <130482@nixpkgs.nixlore.dev>
References: <130482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130482#issuecomment-881958988
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130482` at 22359a5e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- odpdown
- termplay

  2 packages failed to build:

- catt <https://gist.github.com/b56f24c66215f40da2e96ad0e6670962>
- libadwaita <https://gist.github.com/6a9b88e602f3895d1b2d4365632dbec4>

  381 packages skipped due to time constraints:

- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- aravis
- arcan.arcan-wrapped
- arcan.durden-wrapped
- arcan.everyone-wrapped
- arcan.pipeworld-wrapped
- arcan.prio-wrapped
- ...

  82 packages built successfully:

- MIDIVisualizer
- arcan.arcan
- ffmpeg-full (arcan.ffmpeg)
- audio-recorder
- baresip
- botamusique
- brasero
- brasero-original
- byzanz
- enlightenment.rage
- evince (gnome.evince)
- farstream
- gcompris
- get_iplayer
- gmrender-resurrect
- gnome-network-displays
- gnome.gnome-sound-recorder
- gscrabble
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gst_all_1.gst-vaapi
- gtk4
- handbrake
- haruna
- haskellPackages.cut-the-crap
- imagination
- kaidan
- kodi-cli
- libsForQt5.kamoso (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt514.kamoso
- libsForQt514.phonon-backend-gstreamer
- lollypop
- mailnag
- mkchromecast
- moodle-dl
- mopidy-youtube
- mpv
- mpvScripts.mpv-playlistmanager
- pantheon.elementary-camera
- pantheon.elementary-videos
- parlatype
- persepolis
- pithos
- pitivi
- play-with-mpv
- python38Packages.livestreamer
- python38Packages.livestreamer-curses
- python38Packages.pafy
- python38Packages.pydub
- python38Packages.pyglet
- python38Packages.tubeup
- youtube-dl (python38Packages.youtube-dl)
- youtube-dl-light (python38Packages.youtube-dl-light)
- python39Packages.livestreamer
- python39Packages.livestreamer-curses
- python39Packages.pafy
- python39Packages.pydub
- python39Packages.pyglet
- python39Packages.tubeup
- python39Packages.youtube-dl
- python39Packages.youtube-dl-light
- qarte
- qt-video-wlr
- qutebrowser
- qxmpp
- recapp
- restream
- rtmpdump
- rtmpdump_gnutls
- sound-juicer
- streamlink
- streamlink-twitch-gui-bin
- tartube
- transcribe
- xfce.parole
- xpra
- yle-dl
- ytcc
- ytfzf
- ytmdl

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/video/rtmpdump/default.nix:51:5:
```
   |
51 |     license     = licenses.gpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130482` at 22359a5e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- easyeffects
- gtkd
- odpdown
- pulseeffects-legacy
- termplay
- tilix

  1 package failed to build:

- catt <https://gist.github.com/ec723ca2b15787b111517ab2e913a8cc>

  305 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- aravis
- arcan.xarcan
- astroid
- balsa
- bookworm
- ...

  76 packages built successfully:

- arcan.arcan
- ffmpeg-full (arcan.ffmpeg)
- audio-recorder
- baresip
- botamusique
- brasero
- brasero-original
- byzanz
- enlightenment.rage
- evince (gnome.evince)
- farstream
- gcompris
- get_iplayer
- gmrender-resurrect
- gnome-network-displays
- gnome.gnome-sound-recorder
- gscrabble
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gst_all_1.gst-vaapi
- gtk4
- handbrake
- haskellPackages.cut-the-crap
- imagination
- kaidan
- kodi-cli
- libadwaita
- libsForQt5.kamoso (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- libsForQt512.phonon-backend-gstreamer
- libsForQt514.phonon-backend-gstreamer
- lollypop
- mailnag
- mkchromecast
- moodle-dl
- mopidy-youtube
- mpvScripts.mpv-playlistmanager
- pantheon.elementary-camera
- pantheon.elementary-videos
- parlatype
- persepolis
- pithos
- pitivi
- play-with-mpv
- python38Packages.livestreamer
- python38Packages.livestreamer-curses
- python38Packages.pafy
- python38Packages.pydub
- python38Packages.pyglet
- python38Packages.tubeup
- youtube-dl (python38Packages.youtube-dl)
- youtube-dl-light (python38Packages.youtube-dl-light)
- python39Packages.livestreamer
- python39Packages.livestreamer-curses
- python39Packages.pafy
- python39Packages.pydub
- python39Packages.pyglet
- python39Packages.tubeup
- python39Packages.youtube-dl
- python39Packages.youtube-dl-light
- qarte
- qt-video-wlr
- qutebrowser
- qxmpp
- recapp
- rtmpdump
- rtmpdump_gnutls
- sound-juicer
- streamlink
- tartube
- xfce.parole
- xpra
- yle-dl
- ytcc
- ytmdl

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/video/rtmpdump/default.nix:51:5:
```
   |
51 |     license     = licenses.gpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
