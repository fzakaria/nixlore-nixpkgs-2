From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.sounddevice: 0.4.1 -> 0.4.2
Date: Fri, 20 Aug 2021 07:59:07 +0000
Message-ID: <134845.c902509859@nixpkgs.nixlore.dev>
In-Reply-To: <134845@nixpkgs.nixlore.dev>
References: <134845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134845#issuecomment-902509859
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134845` at e95db9d7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- friture
- python38Packages.rtmixer
- python38Packages.sounddevice
- python39Packages.rtmixer
- python39Packages.sounddevice

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/sounddevice/default.nix:34:0:
```
   |
34 |     description = "Play and Record Sound with Python";
   | ^
```
--------

Result of `nixpkgs-review pr 134845` at e95db9d7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- friture
- python38Packages.rtmixer
- python38Packages.sounddevice
- python39Packages.rtmixer
- python39Packages.sounddevice

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/sounddevice/default.nix:34:0:
```
   |
34 |     description = "Play and Record Sound with Python";
   | ^
```
