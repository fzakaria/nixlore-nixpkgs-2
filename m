From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.xtensor-python: init at 0.25.1
Date: Mon, 24 May 2021 18:01:26 +0000
Message-ID: <124278.c847229733@nixpkgs.nixlore.dev>
In-Reply-To: <124278@nixpkgs.nixlore.dev>
References: <124278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124278#issuecomment-847229733
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124278` at a5a7dd34 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python38Packages.xtensor-python <https://gist.github.com/6b48950b9beae68ac024fb9d384da18b>
- python39Packages.xtensor-python <https://gist.github.com/45999580ec62663b9f024e754b670412>
- xtensor <https://gist.github.com/5125a44c673b28e9829be8e78973af58>

  1 package built successfully:

- xtl

  2 suggestions:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/xtensor-python/default.nix:5:3:
```
  |
5 | , python
  |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/xtensor-python/default.nix:1:3:
```
  |
1 | { stdenv
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
