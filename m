From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] telfhash: unstable-2021-01-29 -> 0.9.8
Date: Sat, 11 Sep 2021 00:21:31 +0000
Message-ID: <137305.c917301723@nixpkgs.nixlore.dev>
In-Reply-To: <137305@nixpkgs.nixlore.dev>
References: <137305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137305#issuecomment-917301723
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137305` at f2707dd6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.telfhash
- python39Packages.telfhash

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.073s’
Near pkgs/development/python-modules/telfhash/default.nix:47:0:
```
   |
47 |     description = "Symbol hash for ELF files";
   | ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.077s’
Near pkgs/development/python-modules/telfhash/default.nix:47:0:
```
   |
47 |     description = "Symbol hash for ELF files";
   | ^
```
--------

Result of `nixpkgs-review pr 137305` at c437d5bf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.telfhash <https://gist.github.com/84da5c119cc12d9d40c44aa41cd3ef7e>
- python39Packages.telfhash <https://gist.github.com/9beb4235250da2dc613e849bcf760fee>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
