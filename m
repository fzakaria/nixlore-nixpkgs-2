From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sslyze: 3.1.0 -> 4.1.0
Date: Sat, 08 May 2021 10:33:36 +0000
Message-ID: <122175.c835279050@nixpkgs.nixlore.dev>
In-Reply-To: <122175@nixpkgs.nixlore.dev>
References: <122175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122175#issuecomment-835279050
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122175` at 6a8db92e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- python38Packages.nassl
- sslyze (python38Packages.sslyze)
- python38Packages.tls-parser
- python39Packages.nassl
- python39Packages.sslyze
- python39Packages.tls-parser

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/sslyze/default.nix:52:5:
```
   |
52 |     license = licenses.agpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/nassl/default.nix:132:5:
```
    |
132 |     license = licenses.agpl3;
    |     ^
```
--------

Result of `nixpkgs-review pr 122175` at 6a8db92e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.nassl <https://gist.github.com/879deaf026d41762adc9b7e588fb0877>
- sslyze <https://gist.github.com/d484f6a4c2473e57705e49edfd7299e8> (python38Packages.sslyze)
- python39Packages.nassl <https://gist.github.com/2cbd2b1cc64677a58304d17d253fa418>
- python39Packages.sslyze <https://gist.github.com/9d78e754ef2372a489736f7a0c7a31d5>

  2 packages built successfully:

- python38Packages.tls-parser
- python39Packages.tls-parser

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/sslyze/default.nix:52:5:
```
   |
52 |     license = licenses.agpl3;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, please check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/nassl/default.nix:132:5:
```
    |
132 |     license = licenses.agpl3;
    |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
