From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtheora: Fix compilation when MACOSX_DEPLOYMENT_TARGET=11
Date: Wed, 31 Mar 2021 14:42:59 +0000
Message-ID: <118132.c811123274@nixpkgs.nixlore.dev>
In-Reply-To: <118132@nixpkgs.nixlore.dev>
References: <118132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118132#issuecomment-811123274
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118132` at d55c80cd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  196 packages marked as broken and skipped:

- aqemu
- avxsynth
- betaflight-configurator
- bless
- cl
- couchdb
- couchdb2
- cuter
- devede
- erlangR18
- ...

  6 packages failed to build:

- airtame <https://gist.github.com/0b88e3181c098f55e08ba373616f7145>
- jrePlugin <https://gist.github.com/7ca842f09e18275aa5ced562b222bbf9> (jre8Plugin)
- kodelife <https://gist.github.com/0a9ae9b4c58b08b02e0d36815d8779b6>
- oraclejdk <https://gist.github.com/61cb928b3a89337ef74beae9e8fc8df7> (oraclejdk8)
- oraclejre <https://gist.github.com/81510dfcc55f89e1e92c06d2ae5ad7ab> (oraclejre8)
- svtplay-dl <https://gist.github.com/ff99f25f3e36cd3de2482a58282e5759>

  1150 packages skipped due to time constraints:

- MIDIVisualizer
- _90secondportraits
- acoustidFingerprinter
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- ahoviewer
- alarm-clock-applet
- alass
- alephone
- allegro5
- ...

  45 packages built successfully:

- brasero
- brasero-original
- chromaprint
- corrscope
- dr14_tmeter
- farstream
- ffmpeg (ffmpeg_4)
- ffmpeg-normalize
- ffmpeg_3 (ffmpeg_3_4)
- get_iplayer
- libcanberra-gtk2 (gnome2.libcanberra-gtk2)
- gnome3.gnome-bluetooth
- gnome3.gnome-settings-daemon (gnome3.gnome_settings_daemon)
- gsound (gnome3.gsound)
- gst_all_1.gst-libav
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-plugins-base
- gst_all_1.gst-plugins-good
- gst_all_1.gst-plugins-ugly
- gupnp-dlna
- harvid
- keyfinder-cli
- libcanberra (libcanberra_kde)
- libcanberra-gtk3
- libnice
- qt5.qtmultimedia (libsForQt5.qtmultimedia ,qt515.qtmultimedia)
- libshout
- libtheora
- nice-dcv-client
- pipewire
- python38Packages.gst-python
- python38Packages.ha-ffmpeg
- python38Packages.imageio
- python38Packages.infoqscraper
- python38Packages.moviepy
- python38Packages.pyacoustid
- youtube-dl (python38Packages.youtube-dl)
- python39Packages.ha-ffmpeg
- python39Packages.imageio
- python39Packages.infoqscraper
- roon-server
- togglesg-download
- unpaper
- vcsi
- xjadeo

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
