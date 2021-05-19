From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.karton-dashboard: 1.1.0 -> 1.2.0
Date: Wed, 19 May 2021 11:18:23 +0000
Message-ID: <123666.c844004644@nixpkgs.nixlore.dev>
In-Reply-To: <123666@nixpkgs.nixlore.dev>
References: <123666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123666#issuecomment-844004644
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123666` at e80e3670 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- python38Packages.karton-dashboard
- python39Packages.karton-dashboard
- tests.trivial

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/karton-dashboard/default.nix:37:0:
```
   |
37 |     description = "Web application that allows for Karton task and queue introspection";
   | ^
```
--------

Result of `nixpkgs-review pr 123666` at e80e3670 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.karton-dashboard
- python39Packages.karton-dashboard

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/karton-dashboard/default.nix:37:0:
```
   |
37 |     description = "Web application that allows for Karton task and queue introspection";
   | ^
```
