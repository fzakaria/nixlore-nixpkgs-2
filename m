From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxtest: build using python3
Date: Thu, 29 Apr 2021 18:31:35 +0000
Message-ID: <121179.c829492510@nixpkgs.nixlore.dev>
In-Reply-To: <121179@nixpkgs.nixlore.dev>
References: <121179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121179#issuecomment-829492510
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121179` at 7c938486 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- zyn-fusion <https://gist.github.com/66e2a1e42a0720893599b30753527230> (zynaddsubfx)
- zynaddsubfx-fltk <https://gist.github.com/dc76daab8ca86fc0aff4a7c3e1919c90>
- zynaddsubfx-ntk <https://gist.github.com/4af802527cde9d26756a87f1c448f01e>

  1 package built successfully:

- cxxtest

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/libraries/cxxtest/default.nix:40:0:
```
   |
40 |     description = "Unit testing framework for C++";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121179` at 7c938486 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- cxxtest
- zyn-fusion (zynaddsubfx)
- zynaddsubfx-fltk
- zynaddsubfx-ntk

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/libraries/cxxtest/default.nix:40:0:
```
   |
40 |     description = "Unit testing framework for C++";
   | ^
```
