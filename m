From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pyfaidx: 0.6.1 -> 0.6.2
Date: Tue, 31 Aug 2021 12:35:59 +0000
Message-ID: <136259.c909196612@nixpkgs.nixlore.dev>
In-Reply-To: <136259@nixpkgs.nixlore.dev>
References: <136259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136259#issuecomment-909196612
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136259` at b52793b5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python38Packages.cnvkit
- python39Packages.cnvkit
- truvari

  2 packages built successfully:

- python38Packages.pyfaidx
- python39Packages.pyfaidx

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyfaidx/default.nix:20:0:
```
   |
20 |     description = "Python classes for indexing, retrieval, and in-place modification of FASTA files using a samtools compatible index";
   | ^
```
--------

Result of `nixpkgs-review pr 136259` at b52793b5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.cnvkit <https://gist.github.com/12a8b290368263d4a13a9ee40dbd9bfb>
- python39Packages.cnvkit <https://gist.github.com/b6be9c1a67d6f599051cf76d6c68b518>

  3 packages built successfully:

- python38Packages.pyfaidx
- python39Packages.pyfaidx
- truvari

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pyfaidx/default.nix:20:0:
```
   |
20 |     description = "Python classes for indexing, retrieval, and in-place modification of FASTA files using a samtools compatible index";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
