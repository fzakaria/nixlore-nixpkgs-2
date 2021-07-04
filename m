From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-media-sdk: 21.2.2 -> 21.2.3
Date: Sun, 04 Jul 2021 00:08:11 +0000
Message-ID: <129161.c873487979@nixpkgs.nixlore.dev>
In-Reply-To: <129161@nixpkgs.nixlore.dev>
References: <129161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129161#issuecomment-873487979
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129161` at a16f912f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.rl-coach <https://gist.github.com/95cd0267151d9c2c90ef0719e3a795ce>
- python39Packages.rl-coach <https://gist.github.com/458c334d56293297a8097ed9c0c3a8c9>

  4 packages skipped due to time constraints:

- libsForQt5.kdenlive (libsForQt515.kdenlive ,plasma5Packages.kdenlive)
- libsForQt512.kdenlive
- libsForQt512.soundkonverter
- libsForQt514.kdenlive

  27 packages built successfully:

- MIDIVisualizer
- ffmpeg-full
- handbrake
- imagination
- intel-media-sdk
- soundkonverter (libsForQt5.soundkonverter)
- libsForQt514.soundkonverter
- liquidsoap
- manim
- olive-editor
- printrun
- python38Packages.baselines
- python38Packages.gym
- python38Packages.moderngl-window
- python38Packages.pydub
- python38Packages.pyglet
- python38Packages.pytmx
- python38Packages.roboschool
- python39Packages.baselines
- python39Packages.gym
- python39Packages.moderngl-window
- python39Packages.pydub
- python39Packages.pyglet
- python39Packages.pytmx
- python39Packages.roboschool
- restream
- webcamoid

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
