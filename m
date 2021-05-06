From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.matrix-nio: 0.15.2 -> 0.18.0, update build system and dependencies
Date: Thu, 06 May 2021 18:44:09 +0000
Message-ID: <121942.c833769688@nixpkgs.nixlore.dev>
In-Reply-To: <121942@nixpkgs.nixlore.dev>
References: <121942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121942#issuecomment-833769688
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121942` at c044015b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pantalaimon <https://gist.github.com/1bc558dab4414676bca5ea233272a0cd>

  1 package skipped due to time constraints:

- electrum

  15 packages built successfully:

- matrix-commander
- matrix-synapse
- mautrix-signal
- mirage-im
- python38Packages.aiohttp-socks
- python38Packages.matrix-nio
- python38Packages.python-socks
- python38Packages.signedjson
- python38Packages.unpaddedbase64
- python39Packages.aiohttp-socks
- python39Packages.matrix-nio
- python39Packages.python-socks
- python39Packages.signedjson
- python39Packages.unpaddedbase64
- weechatScripts.weechat-matrix

  6 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/unpaddedbase64/default.nix:23:3:
```
   |
23 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aiohttp-socks/default.nix:21:0:
```
   |
21 |     description = "SOCKS proxy connector for aiohttp";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/python-socks/default.nix:17:0:
```
   |
17 |     description = "Core proxy client (SOCKS4, SOCKS5, HTTP) functionality for Python";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aiohttp-socks/default.nix:20:3:
```
   |
20 |   meta = {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/matrix-nio/default.nix:61:0:
```
   |
61 |     description = "A Python Matrix client library, designed according to sans I/O principles";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/unpaddedbase64/default.nix:25:0:
```
   |
25 |     description = "Unpadded Base64";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121942` at c044015b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pantalaimon <https://gist.github.com/8f6c7605586bcb4d66d6f828aac712e7>

  1 package skipped due to time constraints:

- electrum

  15 packages built successfully:

- matrix-commander
- matrix-synapse
- mautrix-signal
- mirage-im
- python38Packages.aiohttp-socks
- python38Packages.matrix-nio
- python38Packages.python-socks
- python38Packages.signedjson
- python38Packages.unpaddedbase64
- python39Packages.aiohttp-socks
- python39Packages.matrix-nio
- python39Packages.python-socks
- python39Packages.signedjson
- python39Packages.unpaddedbase64
- weechatScripts.weechat-matrix

  7 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aiohttp-socks/default.nix:21:0:
```
   |
21 |     description = "SOCKS proxy connector for aiohttp";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.001s’
Near pkgs/development/python-modules/python-socks/default.nix:17:0:
```
   |
17 |     description = "Core proxy client (SOCKS4, SOCKS5, HTTP) functionality for Python";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/unpaddedbase64/default.nix:23:3:
```
   |
23 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/aiohttp-socks/default.nix:20:3:
```
   |
20 |   meta = {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/python-socks/default.nix:17:0:
```
   |
17 |     description = "Core proxy client (SOCKS4, SOCKS5, HTTP) functionality for Python";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/matrix-nio/default.nix:61:0:
```
   |
61 |     description = "A Python Matrix client library, designed according to sans I/O principles";
   | ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/unpaddedbase64/default.nix:25:0:
```
   |
25 |     description = "Unpadded Base64";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
