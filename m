From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.babelfish: 0.5.5 -> 0.6.0
Date: Fri, 13 Aug 2021 17:07:54 +0000
Message-ID: <133777.c898602453@nixpkgs.nixlore.dev>
In-Reply-To: <133777@nixpkgs.nixlore.dev>
References: <133777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133777#issuecomment-898602453
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133777` at be3fca0d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mnamer <https://gist.github.com/cf735f273cf567bafc40a1f28fc01324>

  7 packages built successfully:

- flexget
- python38Packages.babelfish
- python38Packages.guessit
- python38Packages.subliminal
- python39Packages.babelfish
- python39Packages.guessit
- python39Packages.subliminal

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/babelfish/default.nix:16:0:
```
   |
16 |     description = "A module to work with countries and languages";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/babelfish/default.nix:14:3:
```
   |
14 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133777` at be3fca0d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mnamer <https://gist.github.com/8078ec87bf72caac2e65f4db6c5abe25>

  7 packages built successfully:

- flexget
- python38Packages.babelfish
- python38Packages.guessit
- python38Packages.subliminal
- python39Packages.babelfish
- python39Packages.guessit
- python39Packages.subliminal

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/babelfish/default.nix:16:0:
```
   |
16 |     description = "A module to work with countries and languages";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/babelfish/default.nix:14:3:
```
   |
14 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
