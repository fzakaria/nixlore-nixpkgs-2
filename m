From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: patch CVE-2021-38171 and CVE-2021-38291
Date: Wed, 22 Sep 2021 16:05:08 +0000
Message-ID: <138952.c925070465@nixpkgs.nixlore.dev>
In-Reply-To: <138952@nixpkgs.nixlore.dev>
References: <138952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138952#issuecomment-925070465
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138952` at b1f41c91 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  24 packages marked as broken and skipped:

- betaflight-configurator
- devede
- easyeffects
- emuflight-configurator
- gmtk
- gnome_mplayer
- gopro
- gtkd
- libgroove
- obs-studio-plugins.obs-ndi
- odpdown
- poedit
- processing
- pulseeffects-legacy
- python38Packages.caffe
- python38Packages.foxdot
- python39Packages.caffe
- python39Packages.foxdot
- siril
- sonic-pi
- spotifywm
- tilix
- vbam
- vcs

  5 packages failed to build:

- docear <https://gist.github.com/6be1b3b4897f8894ef8fdb8d026d9bf1>
- jrePlugin <https://gist.github.com/8a0e00a7bdf73b727562f592ee938c98> (jre8Plugin)
- ocrmypdf <https://gist.github.com/e585e46cf5a04c30ad2a743467fb762c> (python39Packages.ocrmypdf)
- oraclejre <https://gist.github.com/f11670baeba1ee0ae5d1cc7e5beca6a5> (oraclejre8)
- roon-server <https://gist.github.com/7d6e0b1b89c56361a8d71df152154fd9>

  990 packages skipped due to time constraints:

- MIDIVisualizer
- acoustidFingerprinter
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- ahoviewer
- alass
- alephone
- alfis
- almanah
- anki
- ...

  58 packages built successfully:

- archivebox
- catt
- chromaprint
- coretoppings
- cyanrip
- dr14_tmeter
- ffmpeg (ffmpeg_4)
- get_iplayer
- gif-for-cli
- giph
- gst_all_1.gst-libav
- gtk-pipe-viewer
- janus-gateway
- keyfinder-cli
- kodi-cli
- libsForQt5.kfilemetadata (libsForQt515.kfilemetadata ,plasma5Packages.kfilemetadata)
- lidarr
- mkchromecast
- mpvScripts.mpv-playlistmanager
- navidrome
- octoprint
- pdfsandwich
- persepolis
- pianobar
- pipe-viewer
- pipewire
- pipewire_0_2
- puddletag
- python38Packages.imageio-ffmpeg
- python38Packages.pafy
- python38Packages.pyacoustid
- python38Packages.tubeup
- python38Packages.youtube-dl
- python38Packages.yt-dlp
- python39Packages.ffmpeg-python
- python39Packages.imageio
- python39Packages.imageio-ffmpeg
- python39Packages.moviepy
- python39Packages.pafy
- python39Packages.pyacoustid
- python39Packages.tubeup
- youtube-dl (python39Packages.youtube-dl)
- yt-dlp (python39Packages.yt-dlp)
- r128gain
- replay-sorcery
- songrec
- srtrelay
- survex
- svtplay-dl
- tauon
- unpaper
- vcsi
- vgmstream
- wf-recorder
- xine-lib
- yle-dl
- ytcc
- ytmdl

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
