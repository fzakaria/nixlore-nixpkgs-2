From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiodiscover: 1.3.3 -> 1.3.4
Date: Tue, 13 Apr 2021 08:14:55 +0000
Message-ID: <119294.c818541961@nixpkgs.nixlore.dev>
In-Reply-To: <119294@nixpkgs.nixlore.dev>
References: <119294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119294#issuecomment-818541961
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119294` at 1b89ff1c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- home-assistant
- python38Packages.aiodiscover
- python38Packages.pyroute2
- python39Packages.aiodiscover
- python39Packages.pyroute2

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/aiodiscover/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aiodiscover/default.nix:38:0:
```
   |
38 |     description = "Python module to discover hosts via ARP and PTR lookup";
   | ^
```
--------

Result of `nixpkgs-review pr 119294` at 1b89ff1c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- home-assistant
- python38Packages.aiodiscover
- python38Packages.pyroute2
- python39Packages.aiodiscover
- python39Packages.pyroute2

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/aiodiscover/default.nix:38:0:
```
   |
38 |     description = "Python module to discover hosts via ARP and PTR lookup";
   | ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/aiodiscover/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
