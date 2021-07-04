From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scp: 0.13.4 -> 0.13.5
Date: Sun, 04 Jul 2021 13:38:16 +0000
Message-ID: <129242.c873592771@nixpkgs.nixlore.dev>
In-Reply-To: <129242@nixpkgs.nixlore.dev>
References: <129242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129242#issuecomment-873592771
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129242` at a2704473 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built successfully:

- ansible (ansible_2_11 ,python38Packages.ansible-core)
- ansible-lint (python38Packages.ansible-lint)
- ansible_2_10 (python38Packages.ansible-base)
- azure-cli
- python38Packages.junos-eznc
- python38Packages.robotframework-sshlibrary
- python38Packages.scp
- python39Packages.ansible-base
- python39Packages.ansible-core
- python39Packages.ansible-lint
- python39Packages.junos-eznc
- python39Packages.robotframework-sshlibrary
- python39Packages.scp

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/scp/default.nix:30:0:
```
   |
30 |     description = "SCP module for paramiko";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/scp/default.nix:31:5:
```
   |
31 |     license = licenses.lgpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 129242` at a2704473 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built successfully:

- ansible (ansible_2_11 ,python38Packages.ansible-core)
- ansible-lint (python38Packages.ansible-lint)
- ansible_2_10 (python38Packages.ansible-base)
- azure-cli
- python38Packages.junos-eznc
- python38Packages.robotframework-sshlibrary
- python38Packages.scp
- python39Packages.ansible-base
- python39Packages.ansible-core
- python39Packages.ansible-lint
- python39Packages.junos-eznc
- python39Packages.robotframework-sshlibrary
- python39Packages.scp

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/scp/default.nix:30:0:
```
   |
30 |     description = "SCP module for paramiko";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/scp/default.nix:31:5:
```
   |
31 |     license = licenses.lgpl3;
   |     ^
```
