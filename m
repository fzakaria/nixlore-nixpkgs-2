From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.dash-html-components: 1.1.3 -> 1.1.4
Date: Sun, 15 Aug 2021 16:55:03 +0000
Message-ID: <134108.c899081053@nixpkgs.nixlore.dev>
In-Reply-To: <134108@nixpkgs.nixlore.dev>
References: <134108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134108#issuecomment-899081053
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134108` at d9284653 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.dash <https://gist.github.com/d3f32b3445f92e4d319846c40e2a56e3>
- python39Packages.dash <https://gist.github.com/b923280cd840428e58f945caabf3aec4>

  2 packages built successfully:

- python38Packages.dash-html-components
- python39Packages.dash-html-components

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dash-html-components/default.nix:19:0:
```
   |
19 |     description = "HTML components for Dash";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134108` at d9284653 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.dash <https://gist.github.com/c3de78ca85176adcfcf88d0f8544acd2>
- python39Packages.dash <https://gist.github.com/b48c3ded93044f826177743b9d23e90c>

  2 packages built successfully:

- python38Packages.dash-html-components
- python39Packages.dash-html-components

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dash-html-components/default.nix:19:0:
```
   |
19 |     description = "HTML components for Dash";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
