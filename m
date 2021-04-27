From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-gitlab: 2.6.0 -> 2.7.1
Date: Tue, 27 Apr 2021 02:54:45 +0000
Message-ID: <120804.c827276081@nixpkgs.nixlore.dev>
In-Reply-To: <120804@nixpkgs.nixlore.dev>
References: <120804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120804#issuecomment-827276081
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120804` at f812b261 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.criticality-score <https://gist.github.com/eb225c6270264c4e6ab9337781257d18>
- python39Packages.criticality-score <https://gist.github.com/bc463876caccfce9507f1bd31a2925e6>

  2 packages built successfully:

- python38Packages.python-gitlab
- python39Packages.python-gitlab

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/python-gitlab/default.nix:38:5:
```
   |
38 |     license = licenses.lgpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120804` at f812b261 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.criticality-score <https://gist.github.com/56373cffee854d3b3fb2e682c7f88b95>
- python39Packages.criticality-score <https://gist.github.com/a1f310c60c037d8cfbc81b9890306223>

  2 packages built successfully:

- python38Packages.python-gitlab
- python39Packages.python-gitlab

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/python-gitlab/default.nix:38:5:
```
   |
38 |     license = licenses.lgpl3;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
