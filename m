From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: enable libdrm
Date: Sat, 24 Jul 2021 12:14:09 +0000
Message-ID: <131260.c886045089@nixpkgs.nixlore.dev>
In-Reply-To: <131260@nixpkgs.nixlore.dev>
References: <131260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131260#issuecomment-886045089
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131260` at f1100e94 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python38Packages.rl-coach <https://gist.github.com/573121ab839139e95ea67dde0fb440a4>

  6 packages skipped due to time constraints:

- libsForQt5.kdenlive (libsForQt515.kdenlive ,plasma5Packages.kdenlive)
- libsForQt512.kdenlive
- libsForQt512.soundkonverter
- libsForQt514.kdenlive
- python39Packages.baselines
- python39Packages.rl-coach

  32 packages built successfully:

- MIDIVisualizer
- arcan.arcan
- arcan.arcan-wrapped
- arcan.durden-wrapped
- arcan.everyone-wrapped
- ffmpeg-full (arcan.ffmpeg)
- arcan.pipeworld-wrapped
- arcan.prio-wrapped
- arcan.xarcan
- handbrake
- imagination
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
- python39Packages.gym
- python39Packages.moderngl-window
- python39Packages.pydub
- python39Packages.pyglet
- python39Packages.pytmx
- python39Packages.roboschool
- restream
- webcamoid

  2 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`configureFlags` cannot contain spaces, please use `configureFlagsArray` in Bash.

Near pkgs/development/libraries/ffmpeg-full/default.nix:261:3:
```
    |
261 |   configureFlags = [
    |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/ffmpeg-full/default.nix:474:5:
```
    |
474 |     license = (
    |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131260` at f1100e94 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python38Packages.rl-coach <https://gist.github.com/926a20757d2e1d481c9d09428a3703e2>

  3 packages skipped due to time constraints:

- libsForQt512.kdenlive
- libsForQt514.kdenlive
- python39Packages.rl-coach

  26 packages built successfully:

- MIDIVisualizer
- arcan.arcan
- ffmpeg-full (arcan.ffmpeg)
- arcan.xarcan
- handbrake
- imagination
- libsForQt5.kdenlive (libsForQt515.kdenlive ,plasma5Packages.kdenlive)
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
- webcamoid

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
