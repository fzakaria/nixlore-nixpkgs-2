From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.awscrt: 0.12.2 -> 0.12.3
Date: Fri, 24 Sep 2021 11:20:26 +0000
Message-ID: <139304.c926547990@nixpkgs.nixlore.dev>
In-Reply-To: <139304@nixpkgs.nixlore.dev>
References: <139304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139304#issuecomment-926547990
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139304` at d49c3d09 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.awscrt
- python39Packages.awscrt

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/awscrt/default.nix:31:0:
```
   |
31 |     description = "Python bindings for the AWS Common Runtime";
   | ^
```
--------

Result of `nixpkgs-review pr 139304` at d49c3d09 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.awscrt
- python39Packages.awscrt

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/awscrt/default.nix:31:0:
```
   |
31 |     description = "Python bindings for the AWS Common Runtime";
   | ^
```
