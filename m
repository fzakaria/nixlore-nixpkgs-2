From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-media-sdk: 20.5.1 -> 21.2.0
Date: Wed, 28 Apr 2021 19:19:09 +0000
Message-ID: <121064.c828715373@nixpkgs.nixlore.dev>
In-Reply-To: <121064@nixpkgs.nixlore.dev>
References: <121064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121064#issuecomment-828715373
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121064` at 8f69ed24 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- libsForQt512.kdenlive
- libsForQt512.soundkonverter
- libsForQt514.kdenlive
- python38Packages.rl-coach
- python39Packages.rl-coach

  8 packages failed to build:

- python38Packages.baselines <https://gist.github.com/411e3c69d9f60b989976f4d4d5d32fc3>
- python38Packages.gym <https://gist.github.com/4558d620d084c8a52b940c0c4b8633d4>
- python38Packages.moderngl-window <https://gist.github.com/92f4573cfcb780c00920c15f681b7af6>
- python38Packages.roboschool <https://gist.github.com/41f105171ec77709fe063b6c74890ade>
- python39Packages.baselines <https://gist.github.com/4f2367485d97a8fe362a2989b57a9126>
- python39Packages.gym <https://gist.github.com/4503367fbe5f8ab8d941e1b70a11ab6a>
- python39Packages.moderngl-window <https://gist.github.com/2fb26633c9c4314df62582e2eca77054>
- python39Packages.roboschool <https://gist.github.com/f6badb1833698439133cfe55280ac91c>

  1 package skipped due to time constraints:

- olive-editor

  17 packages built successfully:

- MIDIVisualizer
- ffmpeg-full
- handbrake
- intel-media-sdk
- libsForQt5.kdenlive (libsForQt515.kdenlive ,plasma5Packages.kdenlive)
- soundkonverter (libsForQt5.soundkonverter)
- libsForQt514.soundkonverter
- liquidsoap
- manim
- printrun
- python38Packages.pydub
- python38Packages.pyglet
- python38Packages.pytmx
- python39Packages.pydub
- python39Packages.pyglet
- python39Packages.pytmx
- webcamoid

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
