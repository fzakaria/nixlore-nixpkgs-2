From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.1.2 -> 29.0.0
Date: Fri, 13 Jan 2023 20:22:37 +0000
Message-ID: <209687.c1382349383@nixpkgs.nixlore.dev>
In-Reply-To: <209687@nixpkgs.nixlore.dev>
References: <209687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209687#issuecomment-1382349383
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good here!

Result of `nixpkgs-review pr 209687` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- obs-studio-plugins.obs-hyperion

  12 packages built:

- obs-studio
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.wlrobs
```
.cache/nixpkgs-review/pr-209687-2 via ❄️  impure (review-shell)
λ obs
...
info: Platform: Wayland
...
info: Kernel Version: Linux 6.1.2
info: Distribution: NixOS "22.11"
info: Session Type: wayland
info: Qt Version: 6.4.1 (runtime), 6.4.1 (compiled)
info: Portable mode: false
...
info: OBS 29.0.0 (linux)
...
info: ---------------------------------
info:   Loaded Modules:
info:     vlc-video.so
info:     text-freetype2.so
info:     rtmp-services.so
info:     obs-x264.so
info:     obs-websocket.so
info:     obs-vst.so
info:     obs-transitions.so
info:     obs-outputs.so
info:     obs-filters.so
info:     obs-ffmpeg.so
info:     obs-browser.so
info:     linux-v4l2.so
info:     linux-pulseaudio.so
info:     linux-pipewire.so
info:     linux-jack.so
info:     linux-capture.so
info:     linux-alsa.so
info:     image-source.so
info:     frontend-tools.so
info:     decklink-output-ui.so
info:     decklink-captions.so
info: ---------------------------------
```
