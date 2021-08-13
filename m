From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.dash-core-components: 1.16.0 -> 1.17.1
Date: Fri, 13 Aug 2021 16:04:11 +0000
Message-ID: <133764.c898566083@nixpkgs.nixlore.dev>
In-Reply-To: <133764@nixpkgs.nixlore.dev>
References: <133764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133764#issuecomment-898566083
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133764` at e98de044 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.dash <https://gist.github.com/ef4df74eafcad0451ad3d37a0c01af36>
- python39Packages.dash <https://gist.github.com/738e627dc0a81317cadf5548ca180cef>

  2 packages built successfully:

- python38Packages.dash-core-components
- python39Packages.dash-core-components

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dash-core-components/default.nix:19:0:
```
   |
19 |     description = "A dash component starter pack";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133764` at e98de044 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.dash <https://gist.github.com/cc45f8e23842ce6e3e8e92e666893e3f>
- python39Packages.dash <https://gist.github.com/f0d66f70f498f815b292938673e23ffe>

  2 packages built successfully:

- python38Packages.dash-core-components
- python39Packages.dash-core-components

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/dash-core-components/default.nix:19:0:
```
   |
19 |     description = "A dash component starter pack";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
