From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imread: 0.7.0 -> 0.7.4, python3Packages.mahotas: 1.4.10 -> 1.4.11
Date: Tue, 25 May 2021 10:22:21 +0000
Message-ID: <124362.c847747901@nixpkgs.nixlore.dev>
In-Reply-To: <124362@nixpkgs.nixlore.dev>
References: <124362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124362#issuecomment-847747901
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124362` at 5822e417 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.mahotas <https://gist.github.com/6a710fe585efca55a1558affaec95670>
- python39Packages.mahotas <https://gist.github.com/8e0ada3d08e890184b1d1d018c384c8f>

  2 packages built successfully:

- python38Packages.imread
- python39Packages.imread

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/mahotas/default.nix:29:3:
```
   |
29 |   checkPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124362` at 5822e417 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.mahotas <https://gist.github.com/4ce24d56eeade6f8698847f89acd0777>
- python39Packages.mahotas <https://gist.github.com/c871f26a3f258e81b247478ff25ff8fa>

  2 packages built successfully:

- python38Packages.imread
- python39Packages.imread

  1 suggestion:

- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/mahotas/default.nix:29:3:
```
   |
29 |   checkPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
