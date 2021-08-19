From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.mecab-python3: 1.0.3 -> 1.0.4
Date: Thu, 19 Aug 2021 15:59:28 +0000
Message-ID: <134613.c902033701@nixpkgs.nixlore.dev>
In-Reply-To: <134613@nixpkgs.nixlore.dev>
References: <134613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134613#issuecomment-902033701
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134613` at 65bb58d8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- tts

  4 packages built successfully:

- python38Packages.mecab-python3
- python38Packages.wordfreq
- python39Packages.mecab-python3
- python39Packages.wordfreq

  3 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/mecab-python3/default.nix:29:0:
```
   |
29 |     description = "A python wrapper for mecab: Morphological Analysis engine";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/mecab-python3/default.nix:31:5:
```
   |
31 |     license = with licenses; [ gpl2 lgpl21 bsd3 ]; # any of the three
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/mecab-python3/default.nix:31:5:
```
   |
31 |     license = with licenses; [ gpl2 lgpl21 bsd3 ]; # any of the three
   |     ^
```
--------

Result of `nixpkgs-review pr 134613` at 65bb58d8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- tts

  4 packages built successfully:

- python38Packages.mecab-python3
- python38Packages.wordfreq
- python39Packages.mecab-python3
- python39Packages.wordfreq

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/mecab-python3/default.nix:31:5:
```
   |
31 |     license = with licenses; [ gpl2 lgpl21 bsd3 ]; # any of the three
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/mecab-python3/default.nix:29:0:
```
   |
29 |     description = "A python wrapper for mecab: Morphological Analysis engine";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/mecab-python3/default.nix:31:5:
```
   |
31 |     license = with licenses; [ gpl2 lgpl21 bsd3 ]; # any of the three
   |     ^
```
