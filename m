From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.05] ffmpeg: patch CVE-2021-38171 and CVE-2021-38291
Date: Thu, 23 Sep 2021 14:28:49 +0000
Message-ID: <139161.c925869025@nixpkgs.nixlore.dev>
In-Reply-To: <139161@nixpkgs.nixlore.dev>
References: <139161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139161#issuecomment-925869025
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139161` at 67d593a3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages marked as broken and skipped:

- betaflight-configurator
- devede
- gmtk
- gnome_mplayer
- gopro
- gtkd
- hydrus
- libgroove
- obs-ndi
- odpdown
- processing
- pulseeffects-legacy
- pulseeffects-pw
- python38Packages.caffe
- python38Packages.foxdot
- python39Packages.caffe
- python39Packages.foxdot
- sonic-pi
- spotifywm
- termplay
- tilix
- vbam
- vcs

  3 packages failed to build:

- docear <https://gist.github.com/151611a9458e181fd9b98d2b3080a3ae>
- jrePlugin <https://gist.github.com/2ad1c51a6fc1829abd1b2dc8c7fcf30d> (jre8Plugin)
- oraclejre <https://gist.github.com/10d286b32d2890f4e4f6790f7c8220d8> (oraclejre8)

  929 packages skipped due to time constraints:

- MIDIVisualizer
- acoustidFingerprinter
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- ahoviewer
- alass
- alephone
- almanah
- anki
- ankisyncd
- ...

  50 packages built successfully:

- cage
- cardboard
- catt
- chromaprint
- dr14_tmeter
- dwl
- ffmpeg (ffmpeg_4)
- get_iplayer
- gif-for-cli
- giph
- gst_all_1.gst-libav
- keyfinder-cli
- kodi-cli
- libretro.freeintv
- libretro.o2em
- libretro.prosystem
- libretro.vecx
- lidarr
- mpvScripts.mpv-playlistmanager
- opsdroid
- pdfsandwich
- pianobar
- pipewire
- pipewire_0_2
- python38Packages.ffmpeg-python
- python38Packages.get-video-properties
- python38Packages.imageio
- python38Packages.imageio-ffmpeg
- python38Packages.moviepy
- python38Packages.pafy
- python38Packages.pyacoustid
- python38Packages.tubeup
- youtube-dl (python38Packages.youtube-dl)
- python39Packages.imageio-ffmpeg
- python39Packages.pafy
- python39Packages.pyacoustid
- python39Packages.tubeup
- python39Packages.youtube-dl
- r128gain
- retroarch
- retroarchBare
- roon-server
- svtplay-dl
- unpaper
- vcsi
- vgmstream
- waybox
- wbg
- wlroots
- xine-lib

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
