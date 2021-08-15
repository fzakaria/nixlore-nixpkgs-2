From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.frozendict: 1.2 -> 2.0.6
Date: Sun, 15 Aug 2021 18:16:35 +0000
Message-ID: <134132.c899091147@nixpkgs.nixlore.dev>
In-Reply-To: <134132@nixpkgs.nixlore.dev>
References: <134132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134132#issuecomment-899091147
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134132` at 515df535 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- markdown-anki-decks <https://gist.github.com/3a8730eecc9c07e6bda971b758a6e937>
- matrix-synapse <https://gist.github.com/35f2bcf0828bbc10dc9de25020037ac3>
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam <https://gist.github.com/7658c1fb111cc00f41f9cead5a961b7b>
- matrixcli <https://gist.github.com/91869c287f1501e89e4c946d48f273e2>
- octoprint <https://gist.github.com/7682023bb7901d5e9d8592d06c5b0a35>
- python38Packages.canonicaljson <https://gist.github.com/53562d1474a6e9cea583495463b09caf>
- python38Packages.signedjson <https://gist.github.com/ad00b424362930eaed5be775100c0308>
- python39Packages.canonicaljson <https://gist.github.com/82480eafa93239a909a5158a3fd75017>
- python39Packages.signedjson <https://gist.github.com/b4849fb164f0a5f5450e7404815c02c1>

  4 packages built successfully:

- python38Packages.frozendict
- python38Packages.genanki
- python39Packages.frozendict
- python39Packages.genanki

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/frozendict/default.nix:15:3:
```
   |
15 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/frozendict/default.nix:17:0:
```
   |
17 |     description = "An immutable dictionary";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134132` at 515df535 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- markdown-anki-decks <https://gist.github.com/b139f23d6ed929e009f7f6a4736a5db4>
- matrix-synapse <https://gist.github.com/b1c9d57d425e7d1901857bb905ca08ba>
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam <https://gist.github.com/909947a8d83cb2b7e161c569dda16354>
- matrixcli <https://gist.github.com/ab6b5ca0ecc7527a47cd1c0c5a1c5f79>
- octoprint <https://gist.github.com/f50709b36d26a5f5f31ca12535c57c28>
- python38Packages.canonicaljson <https://gist.github.com/f334781007f3f488bd7671d34618ba9b>
- python38Packages.signedjson <https://gist.github.com/8361899243688364fc6069576af991a5>
- python39Packages.canonicaljson <https://gist.github.com/c2b3e029818d88077e253d9bcba6f5c0>
- python39Packages.signedjson <https://gist.github.com/de0a322c394533093e020b847877cf68>

  4 packages built successfully:

- python38Packages.frozendict
- python38Packages.genanki
- python39Packages.frozendict
- python39Packages.genanki

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/frozendict/default.nix:15:3:
```
   |
15 |   meta = with lib; {
   |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/frozendict/default.nix:17:0:
```
   |
17 |     description = "An immutable dictionary";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
