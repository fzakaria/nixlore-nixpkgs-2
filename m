From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.falcon: 2.0.0 -> 3.0.1
Date: Wed, 18 Aug 2021 12:22:24 +0000
Message-ID: <134628.c901067997@nixpkgs.nixlore.dev>
In-Reply-To: <134628@nixpkgs.nixlore.dev>
References: <134628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134628#issuecomment-901067997
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134628` at f7d77f85 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages failed to build:

- mailman <https://gist.github.com/bc985da5a8767f141eb8012a99387403>
- python38Packages.hug <https://gist.github.com/e6274d74c8f1e12b26c7bbf951a854fb>
- python38Packages.jupyterlab <https://gist.github.com/f4087385d9aa2ac0c3083f5a99d6d3c3>
- python38Packages.jupyterlab_server <https://gist.github.com/86a42989bd06362338cf6ed08e142870>
- python38Packages.jupytext <https://gist.github.com/9f545c7dc6a4605e23380b62fdc4971d>
- python38Packages.mailman <https://gist.github.com/383cbe66ddd0dd63ef5263a80fac351b>
- python38Packages.mailman-hyperkitty <https://gist.github.com/711586211f65a4eea69aa908078bb5a6>
- python38Packages.openapi-core <https://gist.github.com/34eb275afab65300f7e1bd855ead5052>
- python39Packages.hug <https://gist.github.com/149c27344e563151a7aedfd58de29b4e>
- python39Packages.jupyterlab <https://gist.github.com/f2a09dbfaec62c948aaad767621b9263>
- python39Packages.jupyterlab_server <https://gist.github.com/ec6c965a881d069d0a123bbb6cc45747>
- python39Packages.jupytext <https://gist.github.com/273536ccce219e4c386bfe11b8993020>
- python39Packages.mailman <https://gist.github.com/abf29ba07823bbd4a4141e4bb2e57f0e>
- python39Packages.mailman-hyperkitty <https://gist.github.com/cc9e5879cd9dd797b06b5fcf3af31b39>
- python39Packages.openapi-core <https://gist.github.com/0d15d2ae6c0c50337de469909f518ea2>

  5 packages built successfully:

- pylode
- python38Packages.falcon
- python38Packages.webargs
- python39Packages.falcon
- python39Packages.webargs

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/falcon/default.nix:28:0:
```
   |
28 |     description = "An unladen web framework for building APIs and app backends";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134628` at f7d77f85 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- mailman <https://gist.github.com/ae9ba396f1e1e96d3c934ef379bb6cfa>
- python38Packages.hug <https://gist.github.com/2bf0ae7434e64e7461b8c450af6cedca>
- python38Packages.mailman <https://gist.github.com/9739568cc850456d1a6997b5ff2e25a0>
- python38Packages.mailman-hyperkitty <https://gist.github.com/bf0488ced38181faa7612fb6dcabaee5>
- python39Packages.hug <https://gist.github.com/af1a51acf65ce80bcb9e7e69c5637334>
- python39Packages.mailman <https://gist.github.com/fefbda7a90d2a4bd9eed236cd662f672>
- python39Packages.mailman-hyperkitty <https://gist.github.com/ef175b041e92d4c7d9526f2aa518eac3>

  13 packages built successfully:

- pylode
- python38Packages.falcon
- python38Packages.jupyterlab
- python38Packages.jupyterlab_server
- python38Packages.jupytext
- python38Packages.openapi-core
- python38Packages.webargs
- python39Packages.falcon
- python39Packages.jupyterlab
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.openapi-core
- python39Packages.webargs

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/falcon/default.nix:28:0:
```
   |
28 |     description = "An unladen web framework for building APIs and app backends";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
