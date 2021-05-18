From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyicu: 2.6 -> 2.7.3
Date: Tue, 18 May 2021 01:43:00 +0000
Message-ID: <123428.c842759233@nixpkgs.nixlore.dev>
In-Reply-To: <123428@nixpkgs.nixlore.dev>
References: <123428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123428#issuecomment-842759233
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123428` at f128f87b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python38Packages.fingerprints <https://gist.github.com/5348ba439d13c8b2fc4a62f02e826806>
- python38Packages.normality <https://gist.github.com/bd72a2eb749c74259f3e4963c415bc15>
- python38Packages.scancode-toolkit <https://gist.github.com/cea981d262e18384cf4aba4cd63afdc1>
- python39Packages.fingerprints <https://gist.github.com/5391fa5fedfadbcca31cc354bbec0314>
- python39Packages.normality <https://gist.github.com/4ed1828437db78372212520a72701b2b>
- python39Packages.scancode-toolkit <https://gist.github.com/cbdc741175356514702f43da29b8f386>

  7 packages built successfully:

- gramps
- python38Packages.PyICU
- python38Packages.slob
- python39Packages.PyICU
- python39Packages.slob
- tests.trivial
- xdxf2slob

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyicu/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123428` at f128f87b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python38Packages.fingerprints <https://gist.github.com/c2a453ebac81d1ca8a6471d26d0fa774>
- python38Packages.normality <https://gist.github.com/9d13147691d0adff45b831cb8eacf1bf>
- python38Packages.scancode-toolkit <https://gist.github.com/6ba4b77c2578069a9bcf9287b83adb25>
- python39Packages.fingerprints <https://gist.github.com/02e78c1fa92a562f3a1f8f2685b07138>
- python39Packages.normality <https://gist.github.com/5fe7dce810f3710db3464f1e7ab16a09>
- python39Packages.scancode-toolkit <https://gist.github.com/74950f1422fd372c79373ddc0a43fab9>

  6 packages built successfully:

- gramps
- python38Packages.PyICU
- python38Packages.slob
- python39Packages.PyICU
- python39Packages.slob
- xdxf2slob

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyicu/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
