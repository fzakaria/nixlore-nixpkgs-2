From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pelican: 4.5.4 -> 4.6.0
Date: Thu, 19 Aug 2021 15:52:40 +0000
Message-ID: <134787.c902028780@nixpkgs.nixlore.dev>
In-Reply-To: <134787@nixpkgs.nixlore.dev>
References: <134787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134787#issuecomment-902028780
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134787` at 601377ea run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.pelican <https://gist.github.com/0bb9e07dffc23455c1f8e477eedbdbd3>
- python38Packages.pytomlpp <https://gist.github.com/9b749a0c53dc429de1b12d81d554c2b5>
- python39Packages.pelican <https://gist.github.com/f22a9c8b6ca8bbc1ad4530bbf2547ffd>
- python39Packages.pytomlpp <https://gist.github.com/e82a986c005579a9ee6275e01b12801f>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pelican/default.nix:112:5:
```
    |
112 |     license = licenses.agpl3;
    |     ^
```
- warning: unused-argument

Unused argument: `isPy27`.
Near pkgs/development/python-modules/pelican/default.nix:10:3:
```
   |
10 | , isPy27
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134787` at 601377ea run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.pelican <https://gist.github.com/dda1e8e253f3d0354e714cba7b33005f>
- python38Packages.pytomlpp <https://gist.github.com/8a56509d6436c1c18078e9b10abe1a22>
- python39Packages.pelican <https://gist.github.com/9c4a376a6811fbd8346f82d406b8348d>
- python39Packages.pytomlpp <https://gist.github.com/09567601934128156591e058c63bcb38>

  2 suggestions:

- warning: unused-argument

Unused argument: `isPy27`.
Near pkgs/development/python-modules/pelican/default.nix:10:3:
```
   |
10 | , isPy27
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/pelican/default.nix:112:5:
```
    |
112 |     license = licenses.agpl3;
    |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
