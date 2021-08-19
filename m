From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyglet: 1.4.2 -> 1.5.19
Date: Thu, 19 Aug 2021 15:57:29 +0000
Message-ID: <134735.c902032286@nixpkgs.nixlore.dev>
In-Reply-To: <134735@nixpkgs.nixlore.dev>
References: <134735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134735#issuecomment-902032286
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134735` at d93f8e57 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- printrun
- python38Packages.moderngl-window
- python38Packages.pyglet
- python38Packages.pytmx
- python39Packages.moderngl-window
- python39Packages.pyglet
- python39Packages.pytmx

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pyglet/default.nix:98:0:
```
   |
98 |     description = "A cross-platform windowing and multimedia library";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyglet/default.nix:96:3:
```
   |
96 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 134735` at 5acd0cc9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- printrun
- python38Packages.moderngl-window
- python38Packages.pyglet
- python38Packages.pytmx
- python39Packages.moderngl-window
- python39Packages.pyglet
- python39Packages.pytmx

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyglet/default.nix:105:3:
```
    |
105 |   meta = with lib; {
    |   ^
```
