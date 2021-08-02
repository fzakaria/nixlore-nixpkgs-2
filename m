From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cleanup
Date: Mon, 02 Aug 2021 15:46:40 +0000
Message-ID: <132421.c891131758@nixpkgs.nixlore.dev>
In-Reply-To: <132421@nixpkgs.nixlore.dev>
References: <132421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132421#issuecomment-891131758
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132421` at 438ba6dc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.sphinxcontrib-plantuml
- python39Packages.sphinxcontrib-plantuml

--------

Result of `nixpkgs-review pr 132421` at 438ba6dc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.sphinxcontrib-plantuml
- python39Packages.sphinxcontrib-plantuml

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sphinxcontrib-plantuml/default.nix:25:5:
```
   |
25 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/sphinxcontrib-plantuml/default.nix:23:0:
```
   |
23 |     description = "Provides a Sphinx domain for embedding UML diagram with PlantUML";
   | ^
```
