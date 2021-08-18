From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv: fix OpenCL linkage for 4.x
Date: Wed, 18 Aug 2021 05:57:37 +0000
Message-ID: <134546.c900832912@nixpkgs.nixlore.dev>
In-Reply-To: <134546@nixpkgs.nixlore.dev>
References: <134546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134546#issuecomment-900832912
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134546` at 7dc28c88 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- odpdown
- termplay

  1 package failed to build:

- openmvs <https://gist.github.com/88266a1398ffe61d69197012a2f64347>

  393 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- aravis
- arcan.arcan
- arcan.arcan-wrapped
- arcan.durden-wrapped
- arcan.everyone-wrapped
- ...

  34 packages built successfully:

- audio-recorder
- brasero
- brasero-original
- byzanz
- enlightenment.rage
- evince (gnome.evince)
- farstream
- faust2jack
- frei0r
- gmrender-resurrect
- gnome-network-displays
- gnome.gnome-sound-recorder
- gscrabble
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gst_all_1.gst-vaapi
- kaidan
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- lollypop
- mailnag
- opencv (opencv4)
- opentrack
- pantheon.elementary-camera
- pantheon.elementary-videos
- parlatype
- pithos
- pitivi
- qt-video-wlr
- qutebrowser
- qxmpp
- recapp
- sound-juicer
- transcribe

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134546` at 7dc28c88 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- easyeffects
- gtkd
- odpdown
- pulseeffects-legacy
- siril
- termplay
- tilix

  1 package failed to build:

- openmvs <https://gist.github.com/fa423cd637ac4873cdd308a32c2b2088>

  322 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- alfis
- almanah
- apostrophe
- aravis
- arcan.arcan
- ffmpeg-full (arcan.ffmpeg)
- arcan.xarcan
- astroid
- ...

  32 packages built successfully:

- audio-recorder
- baresip
- brasero
- brasero-original
- byzanz
- enlightenment.rage
- evince (gnome.evince)
- farstream
- faust2jack
- frei0r
- gmrender-resurrect
- gnome.gnome-sound-recorder
- gscrabble
- gst_all_1.gst-editing-services
- gst_all_1.gst-plugins-bad
- gst_all_1.gst-rtsp-server
- gst_all_1.gst-vaapi
- kaidan
- libsForQt5.phonon-backend-gstreamer (libsForQt515.phonon-backend-gstreamer ,plasma5Packages.phonon-backend-gstreamer)
- lollypop
- mailnag
- opencv (opencv4)
- pantheon.elementary-camera
- pantheon.elementary-videos
- parlatype
- pithos
- pitivi
- qt-video-wlr
- qutebrowser
- qxmpp
- recapp
- sound-juicer

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
