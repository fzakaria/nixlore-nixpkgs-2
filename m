From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: init at 2021.07.21
Date: Thu, 22 Jul 2021 21:05:51 +0000
Message-ID: <131110.c885233185@nixpkgs.nixlore.dev>
In-Reply-To: <131110@nixpkgs.nixlore.dev>
References: <131110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131110#issuecomment-885233185
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131110` at ebeb950a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.yt-dlp
- python38Packages.yt-dlp-light
- yt-dlp (python39Packages.yt-dlp)
- yt-dlp-light (python39Packages.yt-dlp-light)

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/misc/yt-dlp/default.nix:56:0:
```
   |
56 |     description = "Command-line tool to download videos from YouTube.com and other sites (youtube-dl fork)";
   | ^
```
- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/tools/misc/yt-dlp/default.nix:1:8:
```
  |
1 | { lib, fetchurl, buildPythonPackage
  |        ^
```
--------

Result of `nixpkgs-review pr 131110` at ebeb950a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.yt-dlp
- python38Packages.yt-dlp-light
- yt-dlp (python39Packages.yt-dlp)
- yt-dlp-light (python39Packages.yt-dlp-light)

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/misc/yt-dlp/default.nix:56:0:
```
   |
56 |     description = "Command-line tool to download videos from YouTube.com and other sites (youtube-dl fork)";
   | ^
```
- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/tools/misc/yt-dlp/default.nix:1:8:
```
  |
1 | { lib, fetchurl, buildPythonPackage
  |        ^
```
