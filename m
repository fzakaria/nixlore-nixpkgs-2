From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.tornado_5: 5.1.1 -> 6.1
Date: Fri, 24 Sep 2021 04:16:14 +0000
Message-ID: <139267.c926329181@nixpkgs.nixlore.dev>
In-Reply-To: <139267@nixpkgs.nixlore.dev>
References: <139267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139267#issuecomment-926329181
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139267` at 82600cea run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python38Packages.graphite_beacon <https://gist.github.com/90b1eae9ca46dbe48893e1e28160f9ff>
- python39Packages.graphite_beacon <https://gist.github.com/2cc65406b2ca7c10c205cd6b53d1c32b>
- streamlit <https://gist.github.com/a1a252d797a65e12cb103f83f5e09b8e>

  2 packages built successfully:

- python38Packages.tornado_5
- python39Packages.tornado_5

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/tornado/5.nix:32:3:
```
   |
32 |   meta = {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/tornado/5.nix:33:0:
```
   |
33 |     description = "A web framework and asynchronous networking library";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139267` at 82600cea run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python38Packages.graphite_beacon <https://gist.github.com/73ad96b2046e6efe5d97ea83a61b0744>
- python39Packages.graphite_beacon <https://gist.github.com/01fba2673ae67c4f5048fe686e19a734>
- streamlit <https://gist.github.com/90271d3d2625f57b005ee789bed2a921>

  2 packages built successfully:

- python38Packages.tornado_5
- python39Packages.tornado_5

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/tornado/5.nix:33:0:
```
   |
33 |     description = "A web framework and asynchronous networking library";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/tornado/5.nix:32:3:
```
   |
32 |   meta = {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
