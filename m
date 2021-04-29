From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ha-ffmpeg: does not depend on ffmpeg_3
Date: Thu, 29 Apr 2021 20:10:04 +0000
Message-ID: <121187.c829562912@nixpkgs.nixlore.dev>
In-Reply-To: <121187@nixpkgs.nixlore.dev>
References: <121187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121187#issuecomment-829562912
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121187` at 0897eb31 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- home-assistant
- python38Packages.ha-ffmpeg
- python39Packages.ha-ffmpeg

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ha-ffmpeg/default.nix:22:0:
```
   |
22 |     description = "Library for home-assistant to handle ffmpeg";
   | ^
```
--------

Result of `nixpkgs-review pr 121187` at 0897eb31 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- home-assistant
- python38Packages.ha-ffmpeg
- python39Packages.ha-ffmpeg

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/ha-ffmpeg/default.nix:22:0:
```
   |
22 |     description = "Library for home-assistant to handle ffmpeg";
   | ^
```
