From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.resolvelib: 0.7.1 -> 0.5.5
Date: Sun, 08 Aug 2021 00:03:37 +0000
Message-ID: <133064.c894720564@nixpkgs.nixlore.dev>
In-Reply-To: <133064@nixpkgs.nixlore.dev>
References: <133064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133064#issuecomment-894720564
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133064` at c070b9e4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- ansible (ansible_2_11 ,python39Packages.ansible-core)
- python38Packages.ansible-core
- python38Packages.resolvelib
- python39Packages.resolvelib

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ansible/core.nix:85:0:
```
   |
85 |     description = "Radically simple IT automation";
   | ^
```
--------

Result of `nixpkgs-review pr 133064` at c070b9e4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- ansible (ansible_2_11 ,python39Packages.ansible-core)
- python38Packages.ansible-core
- python38Packages.resolvelib
- python39Packages.resolvelib

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ansible/core.nix:85:0:
```
   |
85 |     description = "Radically simple IT automation";
   | ^
```
