From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg_5: 5.1 -> 5.1.1
Date: Wed, 31 Aug 2022 22:45:47 +0000
Message-ID: <189170.c1233504428@nixpkgs.nixlore.dev>
In-Reply-To: <189170@nixpkgs.nixlore.dev>
References: <189170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189170#issuecomment-1233504428
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 189170` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- libsForQt512.kdenlive
- libsForQt512.soundkonverter
- libsForQt514.kdenlive
- libsForQt514.soundkonverter

  8 packages failed to build:

-
corrscope
ERROR: Could not find a version that satisfies the requirement attrs<22.0.0,>=21.2.0 (from corrscope) (from versions: none)

ERROR: No matching distribution found for attrs<22.0.0,>=21.2.0

- jellyfin
- jellyfin-ffmpeg
- <strike>obs-studio-plugins.obs-ndi</strike> (requires download / unfree)
- python310Packages.dm-sonnet
logs <https://termbin.com/d8z7>
- python310Packages.tensorflow-datasets
- python39Packages.dm-sonnet
- python39Packages.tensorflow-datasets

  43 packages built:

- MIDIVisualizer
- arcanPackages.all-wrapped
- arcanPackages.arcan
- arcanPackages.arcan-wrapped
- arcanPackages.durden-wrapped
- ffmpeg-full (arcanPackages.ffmpeg)
- arcanPackages.pipeworld-wrapped
- arcanPackages.prio-wrapped
- arcanPackages.xarcan
- ffmpeg_5
- ffmpeg_5-full
- handbrake
- haruna
- imagination
- libsForQt5.kdenlive (libsForQt515.kdenlive ,plasma5Packages.kdenlive)
- soundkonverter (libsForQt5.soundkonverter)
- liquidsoap
- manim
- media-downloader
- megasync
- obs-studio
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.wlrobs
- olive-editor
- printrun
- python310Packages.moderngl-window
- python310Packages.pydub
- python310Packages.pyglet
- python310Packages.pytmx
- python39Packages.moderngl-window
- python39Packages.pydub
- python39Packages.pyglet
- python39Packages.pytmx
- restream
- webcamoid
