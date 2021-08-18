From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.jellyfish: 0.8.2 -> 0.8.8
Date: Wed, 18 Aug 2021 20:01:59 +0000
Message-ID: <134670.c901392618@nixpkgs.nixlore.dev>
In-Reply-To: <134670@nixpkgs.nixlore.dev>
References: <134670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134670#issuecomment-901392618
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134670` at 880cd4ba run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.textacy
- python39Packages.textacy

  8 packages built successfully:

- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- python38Packages.jellyfish
- python38Packages.us
- python39Packages.jellyfish
- python39Packages.us

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/jellyfish/default.nix:22:3:
```
   |
22 |   meta = {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/jellyfish/default.nix:24:0:
```
   |
24 |     description = "Approximate and phonetic matching of strings";
   | ^
```
--------

Result of `nixpkgs-review pr 134670` at 880cd4ba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.textacy <https://gist.github.com/e52f23fcef3c61ae36e35d1002bea01a>
- python39Packages.textacy <https://gist.github.com/15fd37d6d96a4e3ee7fca1151557584d>

  8 packages built successfully:

- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- python38Packages.jellyfish
- python38Packages.us
- python39Packages.jellyfish
- python39Packages.us

  1 suggestion:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/python-modules/jellyfish/default.nix:22:3:
```
   |
22 |   meta = {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
