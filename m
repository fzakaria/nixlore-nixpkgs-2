From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiodiscover: init at 1.3.2
Date: Thu, 01 Apr 2021 00:46:47 +0000
Message-ID: <118176.c811559232@nixpkgs.nixlore.dev>
In-Reply-To: <118176@nixpkgs.nixlore.dev>
References: <118176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118176#issuecomment-811559232
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118176` at dd98712f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.aiodiscover <https://gist.github.com/5b0a527d7be04516a93c4310e65d6348>
- python38Packages.async-dns <https://gist.github.com/e18f773c7d3ba942123617480b4b9683>
- python39Packages.aiodiscover <https://gist.github.com/aa59345fd50ce4b671ae993f3baa2e9d>
- python39Packages.async-dns <https://gist.github.com/950b739e0bfaa6fdb0797007001ed4ff>

  2 packages built successfully:

- python38Packages.pytest-raises
- python39Packages.pytest-raises

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aiodiscover/default.nix:47:0:
```
   |
47 |     description = "Python module to discover hosts via ARP and PTR lookup";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/aiodiscover/default.nix:25:5:
```
   |
25 |     (fetchpatch {
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118176` at dd98712f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.aiodiscover <https://gist.github.com/4de4e231f2d388c3eb3e00d31660f00c>
- python38Packages.async-dns <https://gist.github.com/986b3660fff15bbb4d2fadf0f2cf5ad2>
- python39Packages.aiodiscover <https://gist.github.com/88d5c2b5ad100a2518217f96f6f5e5a9>
- python39Packages.async-dns <https://gist.github.com/10f156f1b95fbcb24216d3069daf914f>

  2 packages built successfully:

- python38Packages.pytest-raises
- python39Packages.pytest-raises

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/aiodiscover/default.nix:25:5:
```
   |
25 |     (fetchpatch {
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aiodiscover/default.nix:47:0:
```
   |
47 |     description = "Python module to discover hosts via ARP and PTR lookup";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
