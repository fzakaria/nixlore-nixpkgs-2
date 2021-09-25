From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.sphinxcontrib-plantuml: 0.21 -> 0.22
Date: Sat, 25 Sep 2021 15:14:25 +0000
Message-ID: <139427.c927135195@nixpkgs.nixlore.dev>
In-Reply-To: <139427@nixpkgs.nixlore.dev>
References: <139427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139427#issuecomment-927135195
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139427` at 56e4a33b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.sphinxcontrib-plantuml
- python39Packages.sphinxcontrib-plantuml

--------

Result of `nixpkgs-review pr 139427` at 56e4a33b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.sphinxcontrib-plantuml
- python39Packages.sphinxcontrib-plantuml

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/sphinxcontrib-plantuml/default.nix:23:0:
```
   |
23 |     description = "Provides a Sphinx domain for embedding UML diagram with PlantUML";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sphinxcontrib-plantuml/default.nix:25:5:
```
   |
25 |     maintainers = with maintainers; [ ];
   |     ^
```
