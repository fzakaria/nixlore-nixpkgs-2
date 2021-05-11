From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webssh: init at 1.5.3
Date: Tue, 11 May 2021 09:57:47 +0000
Message-ID: <122559.c838191079@nixpkgs.nixlore.dev>
In-Reply-To: <122559@nixpkgs.nixlore.dev>
References: <122559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122559#issuecomment-838191079
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122559` at 6082d283 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.webssh
- python39Packages.webssh

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/webssh/default.nix:18:0:
```
   |
18 |     description = "Web based ssh client";
   | ^
```
--------

Result of `nixpkgs-review pr 122559` at 6082d283 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.webssh
- python39Packages.webssh

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/webssh/default.nix:18:0:
```
   |
18 |     description = "Web based ssh client";
   | ^
```
