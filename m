From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.ncclient: 0.6.9 -> 0.6.10
Date: Fri, 26 Mar 2021 16:26:47 +0000
Message-ID: <117705.c808352794@nixpkgs.nixlore.dev>
In-Reply-To: <117705@nixpkgs.nixlore.dev>
References: <117705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117705#issuecomment-808352794
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117705` at 402a8857 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages built successfully:

- ansible (ansible_2_10)
- ansible-lint (python38Packages.ansible-lint)
- ansible_2_8
- ansible_2_9 (python38Packages.ansible)
- kargo
- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python38Packages.entrance-with-router-features
- python38Packages.junos-eznc
- python38Packages.ncclient
- python38Packages.pytest-ansible
- python39Packages.ansible
- python39Packages.ansible-kernel
- python39Packages.ansible-lint
- python39Packages.ansible-runner
- python39Packages.entrance-with-router-features
- python39Packages.junos-eznc
- python39Packages.ncclient
- python39Packages.pytest-ansible

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ncclient/default.nix:35:0:
```
   |
35 |     description = "Python library for NETCONF clients";
   | ^
```
--------

Result of `nixpkgs-review pr 117705` at 402a8857 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages skipped due to time constraints:

- python38Packages.ansible-kernel
- python38Packages.ansible-runner
- python39Packages.ansible-kernel
- python39Packages.ansible-lint
- python39Packages.ansible-runner
- python39Packages.entrance-with-router-features

  13 packages built successfully:

- ansible (ansible_2_10)
- ansible-lint (python38Packages.ansible-lint)
- ansible_2_8
- ansible_2_9 (python38Packages.ansible)
- kargo
- python38Packages.entrance-with-router-features
- python38Packages.junos-eznc
- python38Packages.ncclient
- python38Packages.pytest-ansible
- python39Packages.ansible
- python39Packages.junos-eznc
- python39Packages.ncclient
- python39Packages.pytest-ansible

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ncclient/default.nix:35:0:
```
   |
35 |     description = "Python library for NETCONF clients";
   | ^
```
