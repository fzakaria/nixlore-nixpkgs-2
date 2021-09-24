From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.tornado_4: 4.5.3 -> 6.1
Date: Fri, 24 Sep 2021 02:34:24 +0000
Message-ID: <139266.c926297373@nixpkgs.nixlore.dev>
In-Reply-To: <139266@nixpkgs.nixlore.dev>
References: <139266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139266#issuecomment-926297373
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139266` at ad5f1f3f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- circus <https://gist.github.com/214aa0b583cac965a39f025e90ee34c0>
- grab-site <https://gist.github.com/4b0d1ae073d3fe89baae44946ed61a73>
- home-assistant <https://gist.github.com/c0edd3c4c269e38eaa1b1dbd5c447290>
- python38Packages.abodepy <https://gist.github.com/ee2aef87a1d8eacff709d64a8994b94d>
- python38Packages.lomond <https://gist.github.com/ba3fa399ba4a0216638510f9eea0c5b3>
- python39Packages.abodepy <https://gist.github.com/afc11d2eb38305aaf07b4a7248663164>
- python39Packages.lomond <https://gist.github.com/5e5f548a44d48b212a16178291675f85>

  2 packages built successfully:

- python38Packages.tornado_4
- python39Packages.tornado_4

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/tornado/4.nix:32:3:
```
   |
32 |   meta = {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/tornado/4.nix:33:0:
```
   |
33 |     description = "A web framework and asynchronous networking library";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139266` at ad5f1f3f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- circus <https://gist.github.com/539f754ac4ae02570649c783806e9196>
- grab-site <https://gist.github.com/cdbd7f8a47389f6ce6864f20ff4e1e72>
- home-assistant <https://gist.github.com/eca1296654e0f1b020579c001fe35899>
- python38Packages.abodepy <https://gist.github.com/95cbe624a6e5032d00ea86a2469638cd>
- python38Packages.lomond <https://gist.github.com/67bfd7ef1277500dbc10bbff50ed1472>
- python39Packages.abodepy <https://gist.github.com/bd4f7028bca37ba23f7a346c85ace4db>
- python39Packages.lomond <https://gist.github.com/dc9b7c2a743417ab2100e0549df2b21e>

  2 packages built successfully:

- python38Packages.tornado_4
- python39Packages.tornado_4

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/tornado/4.nix:32:3:
```
   |
32 |   meta = {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/tornado/4.nix:33:0:
```
   |
33 |     description = "A web framework and asynchronous networking library";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
