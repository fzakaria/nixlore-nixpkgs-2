From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.4.4 -> 7.10.0
Date: Sat, 26 Jun 2021 05:01:29 +0000
Message-ID: <128145.c868948518@nixpkgs.nixlore.dev>
In-Reply-To: <128145@nixpkgs.nixlore.dev>
References: <128145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128145#issuecomment-868948518
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128145` at ea4d4bf2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- python38Packages.aiohttp-apispec
- python38Packages.apispec3
- python38Packages.libtorrent-rasterbar-1_2_x
- python38Packages.webargs5
- python39Packages.aiohttp-apispec
- python39Packages.apispec3
- python39Packages.libtorrent-rasterbar-1_2_x
- python39Packages.webargs5
- tribler

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aiohttp-apispec/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aiohttp-apispec/default.nix:21:0:
```
   |
21 |     description = "Build and document REST APIs with aiohttp and apispec";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/webargs/5.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/webargs/5.nix:20:0:
```
   |
20 |     description = "Build and document REST APIs with aiohttp and apispec";
   | ^
```
--------

Result of `nixpkgs-review pr 128145` at ea4d4bf2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python38Packages.aiohttp-apispec <https://gist.github.com/f45aefdb96459f59aab0cddf877fcaab>
- python39Packages.aiohttp-apispec <https://gist.github.com/19743da6b815933703dcd50a6586a3e6>
- tribler <https://gist.github.com/b41f5ba7a597dfaae77cfd2c1bc62183>

  6 packages built successfully:

- python38Packages.apispec3
- python38Packages.libtorrent-rasterbar-1_2_x
- python38Packages.webargs5
- python39Packages.apispec3
- python39Packages.libtorrent-rasterbar-1_2_x
- python39Packages.webargs5

  4 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/webargs/5.nix:20:0:
```
   |
20 |     description = "Build and document REST APIs with aiohttp and apispec";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aiohttp-apispec/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/webargs/5.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aiohttp-apispec/default.nix:21:0:
```
   |
21 |     description = "Build and document REST APIs with aiohttp and apispec";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
