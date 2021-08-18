From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.alectryon: patch to fix permission issues
Date: Wed, 18 Aug 2021 03:27:26 +0000
Message-ID: <134529.c900784585@nixpkgs.nixlore.dev>
In-Reply-To: <134529@nixpkgs.nixlore.dev>
References: <134529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134529#issuecomment-900784585
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134529` at 6f31f848 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.alectryon
- python39Packages.alectryon

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/alectryon/default.nix:13:15:
```
   |
13 |   patches = [ ./c779def3fa268e703d4e0ff8ae0b2981e194b269.patch ];
   |               ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/alectryon/default.nix:27:0:
```
   |
27 |     description = "A collection of tools for writing technical documents that mix Coq code and prose";
   | ^
```
--------

Result of `nixpkgs-review pr 134529` at 6f31f848 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.alectryon
- python39Packages.alectryon

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/alectryon/default.nix:13:15:
```
   |
13 |   patches = [ ./c779def3fa268e703d4e0ff8ae0b2981e194b269.patch ];
   |               ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/alectryon/default.nix:27:0:
```
   |
27 |     description = "A collection of tools for writing technical documents that mix Coq code and prose";
   | ^
```
