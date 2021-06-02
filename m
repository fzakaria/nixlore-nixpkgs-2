From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible: 2.11.0 -> 2.11.1
Date: Wed, 02 Jun 2021 18:01:28 +0000
Message-ID: <125401.c853266138@nixpkgs.nixlore.dev>
In-Reply-To: <125401@nixpkgs.nixlore.dev>
References: <125401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125401#issuecomment-853266138
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125401` at 41f507b1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ansible (ansible_2_11 ,python38Packages.ansible-core)
- python39Packages.ansible-core

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ansible/core.nix:78:0:
```
   |
78 |     description = "Radically simple IT automation";
   | ^
```
--------

Result of `nixpkgs-review pr 125401` at 41f507b1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ansible (ansible_2_11 ,python38Packages.ansible-core)
- python39Packages.ansible-core

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ansible/core.nix:78:0:
```
   |
78 |     description = "Radically simple IT automation";
   | ^
```
