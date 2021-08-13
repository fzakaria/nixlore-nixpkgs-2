From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.click-help-colors: 0.9 -> 0.9.1
Date: Fri, 13 Aug 2021 21:12:06 +0000
Message-ID: <133797.c898722809@nixpkgs.nixlore.dev>
In-Reply-To: <133797@nixpkgs.nixlore.dev>
References: <133797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133797#issuecomment-898722809
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133797` at d3d60a08 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.gradient <https://gist.github.com/e334508cc5542ebb21b58762595f24c1>
- python39Packages.gradient <https://gist.github.com/32f76100c502b049f6086812e0825e4b>

  2 packages built successfully:

- python38Packages.click-help-colors
- python39Packages.click-help-colors

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/click-help-colors/default.nix:23:0:
```
   |
23 |     description = "Colorization of help messages in Click";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133797` at d3d60a08 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.gradient <https://gist.github.com/12afcb1d815b20a4c0eb58a1b560fdf7>
- python39Packages.gradient <https://gist.github.com/35d2ec7444faa6d4c3f84c9b01379728>

  2 packages built successfully:

- python38Packages.click-help-colors
- python39Packages.click-help-colors

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/click-help-colors/default.nix:23:0:
```
   |
23 |     description = "Colorization of help messages in Click";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
