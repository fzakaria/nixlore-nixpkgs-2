From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bitstring: 3.1.7 -> 3.1.9
Date: Wed, 21 Jul 2021 13:58:29 +0000
Message-ID: <130863.c884211728@nixpkgs.nixlore.dev>
In-Reply-To: <130863@nixpkgs.nixlore.dev>
References: <130863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130863#issuecomment-884211728
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130863` at 67402af7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages failed to build:

- chia <https://gist.github.com/de9f03275462d4d4dbc5343d5c8a3cb3>
- python38Packages.ailment <https://gist.github.com/2f3883627a9cadcef2c6b61c38d7a935>
- python38Packages.angr <https://gist.github.com/632c8fbd4b39cf9dd96933eea0d118ce>
- python38Packages.angrop <https://gist.github.com/717b92cac8ca3fd86d585a7744d0e510>
- python38Packages.cle <https://gist.github.com/a8ce3a2b9a80bc7db1e9d75de2190dd1>
- python38Packages.pyvex <https://gist.github.com/4953e38a93ec8ad7093bd157230dd6cd>
- python39Packages.ailment <https://gist.github.com/874183a5b66acaf78f3eedeafb8c6dd2>
- python39Packages.angr <https://gist.github.com/6bbc17e5a33c168c92c64d4a623159ac>
- python39Packages.angrop <https://gist.github.com/4ba644d2ae05c708660578ddf2f6a0cb>
- python39Packages.cle <https://gist.github.com/3602c6b16effe526b4688bb30bef6c9b>
- python39Packages.pyvex <https://gist.github.com/2fafbd94f3e9b277441ec8dafe38fd24>

  1 package skipped due to time constraints:

- electrum

  11 packages built successfully:

- cantoolz
- esptool
- opsdroid
- python38Packages.aiolifx
- python38Packages.aiolifx-effects
- python38Packages.bitstring
- python38Packages.pysml
- python39Packages.aiolifx
- python39Packages.aiolifx-effects
- python39Packages.bitstring
- python39Packages.pysml

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/bitstring/default.nix:13:0:
```
   |
13 |     description = "Module for binary data manipulation";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130863` at 67402af7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages skipped due to time constraints:

- cantoolz
- chia
- electrum
- esphome
- opsdroid

  19 packages built successfully:

- esptool
- python38Packages.ailment
- python38Packages.aiolifx
- python38Packages.aiolifx-effects
- python38Packages.angr
- python38Packages.angrop
- python38Packages.bitstring
- python38Packages.cle
- python38Packages.pysml
- python38Packages.pyvex
- python39Packages.ailment
- python39Packages.aiolifx
- python39Packages.aiolifx-effects
- python39Packages.angr
- python39Packages.angrop
- python39Packages.bitstring
- python39Packages.cle
- python39Packages.pysml
- python39Packages.pyvex

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/bitstring/default.nix:13:0:
```
   |
13 |     description = "Module for binary data manipulation";
   | ^
```
