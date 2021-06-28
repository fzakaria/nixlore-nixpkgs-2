From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-av1: 0.8.6 -> 0.8.7
Date: Mon, 28 Jun 2021 23:07:17 +0000
Message-ID: <128528.c870104059@nixpkgs.nixlore.dev>
In-Reply-To: <128528@nixpkgs.nixlore.dev>
References: <128528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128528#issuecomment-870104059
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128528` at aeb634d5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.rl-coach <https://gist.github.com/07465a0849bb1db774ca00c7685acc6b>
- python39Packages.rl-coach <https://gist.github.com/426efe9a5b9011771ec05daac390f1d8>

  4 packages skipped due to time constraints:

- libsForQt512.kdenlive
- libsForQt512.soundkonverter
- libsForQt514.kdenlive
- libsForQt514.soundkonverter

  27 packages built successfully:

- MIDIVisualizer
- ffmpeg-full
- handbrake
- imagination
- libsForQt5.kdenlive (libsForQt515.kdenlive ,plasma5Packages.kdenlive)
- soundkonverter (libsForQt5.soundkonverter)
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
- svt-av1
- webcamoid

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128528` at aeb634d5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- svt-av1
