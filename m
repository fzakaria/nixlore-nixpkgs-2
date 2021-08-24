From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.django-versatileimagefield: 2.1 -> 2.2
Date: Tue, 24 Aug 2021 05:44:42 +0000
Message-ID: <135506.c904339827@nixpkgs.nixlore.dev>
In-Reply-To: <135506@nixpkgs.nixlore.dev>
References: <135506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135506#issuecomment-904339827
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135506` at b90c0a3e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django-versatileimagefield
- python39Packages.django-versatileimagefield

  2 suggestions:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/django-versatileimagefield/default.nix:5:3:
```
  |
5 | , python
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-versatileimagefield/default.nix:26:0:
```
   |
26 |     description = "Replaces django's ImageField with a more flexible interface";
   | ^
```
--------

Result of `nixpkgs-review pr 135506` at b90c0a3e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.django-versatileimagefield
- python39Packages.django-versatileimagefield

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/django-versatileimagefield/default.nix:26:0:
```
   |
26 |     description = "Replaces django's ImageField with a more flexible interface";
   | ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/django-versatileimagefield/default.nix:5:3:
```
  |
5 | , python
  |   ^
```
