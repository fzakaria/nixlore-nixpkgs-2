From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.flufl_bounce: 3.0.2 -> 4.0
Date: Mon, 13 Sep 2021 08:00:34 +0000
Message-ID: <137618.c917938563@nixpkgs.nixlore.dev>
In-Reply-To: <137618@nixpkgs.nixlore.dev>
References: <137618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137618#issuecomment-917938563
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137618` at 3abea2e4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- mailman <https://gist.github.com/05fa99f7919a0599e3d31f891e8b87c1>
- python38Packages.mailman <https://gist.github.com/58ebcb5297c4512ff3d2c2361a6d050d>
- python38Packages.mailman-hyperkitty <https://gist.github.com/ff806e0fe3f866d53aa69f487c8021c1>
- python39Packages.mailman <https://gist.github.com/cad2673b4e9b000ee2a53f5b20054fde>
- python39Packages.mailman-hyperkitty <https://gist.github.com/5d99b4791857cdcb7132172b9d199057>

  2 packages built successfully:

- python38Packages.flufl_bounce
- python39Packages.flufl_bounce

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flufl/bounce.nix:7:3:
```
  |
7 |   buildInputs = [ nose2 ];
  |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/flufl/bounce.nix:7:3:
```
  |
7 |   buildInputs = [ nose2 ];
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137618` at 3abea2e4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- mailman <https://gist.github.com/df174f77929d79085f5495ee5629d54d>
- python38Packages.mailman <https://gist.github.com/2177b62fc4107ef7fa3f9e240a2d947e>
- python38Packages.mailman-hyperkitty <https://gist.github.com/8873dff4fbcab9e0681f73aa922d9b5f>
- python39Packages.mailman <https://gist.github.com/1464e01656a07c30ffea107e8d9a9070>
- python39Packages.mailman-hyperkitty <https://gist.github.com/5385f15e507ed171831fe8b3b9c5ea1c>

  2 packages built successfully:

- python38Packages.flufl_bounce
- python39Packages.flufl_bounce

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flufl/bounce.nix:7:3:
```
  |
7 |   buildInputs = [ nose2 ];
  |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/flufl/bounce.nix:7:3:
```
  |
7 |   buildInputs = [ nose2 ];
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
