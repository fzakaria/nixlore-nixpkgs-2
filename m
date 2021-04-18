From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [staging-next] python3Packages:*, fixes
Date: Sun, 18 Apr 2021 18:42:11 +0000
Message-ID: <119819.c822039960@nixpkgs.nixlore.dev>
In-Reply-To: <119819@nixpkgs.nixlore.dev>
References: <119819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119819#issuecomment-822039960
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119819` at e737b158 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- python38Packages.dask-ml
- python38Packages.spacy
- python38Packages.textacy
- python38Packages.thinc
- python39Packages.spacy
- python39Packages.textacy
- python39Packages.thinc

  11 packages built successfully:

- check-esxi-hardware
- python38Packages.dask-glm
- python38Packages.pywbem
- python38Packages.uncompyle6
- unrpa (python38Packages.unrpa)
- python38Packages.xdis
- python38Packages.yamlloader
- python39Packages.dask-glm
- python39Packages.pywbem
- python39Packages.xdis
- python39Packages.yamlloader

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/xdis/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/yamlloader/default.nix:29:0:
```
   |
29 |     description = "A case-insensitive list for Python";
   | ^
```
--------

Result of `nixpkgs-review pr 119819` at e737b158 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.textacy
- python39Packages.textacy

  2 packages failed to build:

- python38Packages.spacy <https://gist.github.com/cee5aded898980e7cbf68717f8336b52>
- python39Packages.spacy <https://gist.github.com/ec20eb2da4178f7e12756a981ca36579>

  2 packages skipped due to time constraints:

- lutris
- python38Packages.dask-ml

  15 packages built successfully:

- check-esxi-hardware
- lutris-free
- lutris-unwrapped
- python38Packages.dask-glm
- python38Packages.pywbem
- python38Packages.thinc
- python38Packages.uncompyle6
- unrpa (python38Packages.unrpa)
- python38Packages.xdis
- python38Packages.yamlloader
- python39Packages.dask-glm
- python39Packages.pywbem
- python39Packages.thinc
- python39Packages.xdis
- python39Packages.yamlloader

  3 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.001s’
Near pkgs/applications/misc/lutris/default.nix:127:0:
```
    |
127 |     description = "Open Source gaming platform for GNU/Linux";
    | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/xdis/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/yamlloader/default.nix:29:0:
```
   |
29 |     description = "A case-insensitive list for Python";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
