From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.palace: init at 0.2.5
Date: Thu, 29 Jul 2021 16:58:18 +0000
Message-ID: <131973.c889309171@nixpkgs.nixlore.dev>
In-Reply-To: <131973@nixpkgs.nixlore.dev>
References: <131973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131973#issuecomment-889309171
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131973` at bd974acd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.palace
- python39Packages.palace

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/palace/default.nix:29:0:
```
   |
29 |     description = "Pythonic Audio Library and Codecs Environment";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/palace/default.nix:17:15:
```
   |
17 |   patches = [ ./alure2-config.diff ];
   |               ^
```
--------

Result of `nixpkgs-review pr 131973` at 734d1a48 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.palace
- python39Packages.palace

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/palace/default.nix:30:0:
```
   |
30 |     description = "Pythonic Audio Library and Codecs Environment";
   | ^
```
