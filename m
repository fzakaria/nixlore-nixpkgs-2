From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.envisage: 4.9.2 -> 5.0.0
Date: Fri, 26 Mar 2021 18:57:51 +0000
Message-ID: <117719.c808446561@nixpkgs.nixlore.dev>
In-Reply-To: <117719@nixpkgs.nixlore.dev>
References: <117719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117719#issuecomment-808446561
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117719` at 54831621 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- python38Packages.mayavi
- python39Packages.mayavi

  3 packages built successfully:

- python38Packages.envisage
- python39Packages.apptools
- python39Packages.envisage

  3 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/envisage/default.nix:1:19:
```
  |
1 | { lib, fetchPypi, fetchpatch, isPy27
  |                   ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/apptools/default.nix:4:3:
```
  |
4 | , pythonOlder, importlib-resources
  |   ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/envisage/default.nix:4:3:
```
  |
4 | , python, ipykernel, ipython
  |   ^
```
