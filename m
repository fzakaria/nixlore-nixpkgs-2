From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyeconet: init at 0.1.13
Date: Sat, 10 Apr 2021 22:21:52 +0000
Message-ID: <119083.c817210053@nixpkgs.nixlore.dev>
In-Reply-To: <119083@nixpkgs.nixlore.dev>
References: <119083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119083#issuecomment-817210053
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119083` at 27b43667 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- home-assistant
- python38Packages.pyeconet
- python39Packages.pyeconet

  3 suggestions:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/pyeconet/default.nix:5:3:
```
  |
5 | , pytestCheckHook
  |   ^
```
- warning: unused-argument

Unused argument: `mock`.
Near pkgs/development/python-modules/pyeconet/default.nix:8:3:
```
  |
8 | , mock
  |   ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/pyeconet/default.nix:6:3:
```
  |
6 | , pythonOlder
  |   ^
```
--------

Result of `nixpkgs-review pr 119083` at 27b43667 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- home-assistant
- python38Packages.pyeconet
- python39Packages.pyeconet

  3 suggestions:

- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/pyeconet/default.nix:6:3:
```
  |
6 | , pythonOlder
  |   ^
```
- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/pyeconet/default.nix:5:3:
```
  |
5 | , pytestCheckHook
  |   ^
```
- warning: unused-argument

Unused argument: `mock`.
Near pkgs/development/python-modules/pyeconet/default.nix:8:3:
```
  |
8 | , mock
  |   ^
```
