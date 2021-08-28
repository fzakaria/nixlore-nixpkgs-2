From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pygame: 2.0.1 -> 2.1.0
Date: Sat, 28 Aug 2021 05:41:17 +0000
Message-ID: <136009.c907574539@nixpkgs.nixlore.dev>
In-Reply-To: <136009@nixpkgs.nixlore.dev>
References: <136009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136009#issuecomment-907574539
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136009` at b95c5d0f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- impressive

  2 packages failed to build:

- python38Packages.rl-coach <https://gist.github.com/d3dd68e4d074b8883f74080bb6c6c6e4>
- python39Packages.rl-coach <https://gist.github.com/d911575d4c405685f08771c77f18116c>

  16 packages built successfully:

- _20kly
- brutalmaze
- cantoolz
- endgame-singularity
- frescobaldi
- gnome.aisleriot
- pysolfc
- python38Packages.mido
- python38Packages.pygame
- python38Packages.pygame-gui
- python38Packages.pytmx
- python39Packages.mido
- python39Packages.pygame
- python39Packages.pygame-gui
- python39Packages.pytmx
- video2midi

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pygame/default.nix:66:0:
```
   |
66 |     description = "Python library for games";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 136009` at b95c5d0f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- impressive

  2 packages failed to build:

- python38Packages.rl-coach <https://gist.github.com/d53c11d7eba837a0540bbd0ea5cf1bdf>
- python39Packages.rl-coach <https://gist.github.com/820668d1dd0d2528bccc4c3df6ef0b45>

  16 packages built successfully:

- _20kly
- brutalmaze
- cantoolz
- endgame-singularity
- frescobaldi
- gnome.aisleriot
- pysolfc
- python38Packages.mido
- python38Packages.pygame
- python38Packages.pygame-gui
- python38Packages.pytmx
- python39Packages.mido
- python39Packages.pygame
- python39Packages.pygame-gui
- python39Packages.pytmx
- video2midi

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pygame/default.nix:66:0:
```
   |
66 |     description = "Python library for games";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
