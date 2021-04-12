From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.karton-dashboard: init at 1.1.0
Date: Mon, 12 Apr 2021 13:56:49 +0000
Message-ID: <119214.c817834201@nixpkgs.nixlore.dev>
In-Reply-To: <119214@nixpkgs.nixlore.dev>
References: <119214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119214#issuecomment-817834201
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119214` at 05e607bd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.karton-dashboard
- python39Packages.karton-dashboard

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/karton-dashboard/default.nix:38:0:
```
   |
38 |     description = "Web application that allows for Karton task and queue introspection";
   | ^
```
--------

Result of `nixpkgs-review pr 119214` at 05e607bd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.karton-dashboard
- python39Packages.karton-dashboard

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/karton-dashboard/default.nix:38:0:
```
   |
38 |     description = "Web application that allows for Karton task and queue introspection";
   | ^
```
