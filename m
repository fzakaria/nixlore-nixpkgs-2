From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.dash-html-components: 1.1.3 -> 1.1.4
Date: Fri, 13 Aug 2021 22:43:14 +0000
Message-ID: <133810.c898755567@nixpkgs.nixlore.dev>
In-Reply-To: <133810@nixpkgs.nixlore.dev>
References: <133810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133810#issuecomment-898755567
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133810` at 7d0232a5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.dash <https://gist.github.com/c0ebf3ba452961f4a3922ed60f08ecb6>
- python39Packages.dash <https://gist.github.com/873e450ab07ad017349dd9e464143221>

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

Result of `nixpkgs-review pr 133810` at 7d0232a5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.dash <https://gist.github.com/25e0a597167ea7fb20304227ccde2c43>
- python39Packages.dash <https://gist.github.com/c726106ccd1920865dc584a05f6d5d7b>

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
