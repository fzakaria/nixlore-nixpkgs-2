From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2021.08.02 -> 2021.08.10
Date: Tue, 24 Aug 2021 15:52:03 +0000
Message-ID: <135536.c904763185@nixpkgs.nixlore.dev>
In-Reply-To: <135536@nixpkgs.nixlore.dev>
References: <135536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135536#issuecomment-904763185
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135536` at 7004e529 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- python38Packages.yt-dlp
- python38Packages.yt-dlp-light
- yt-dlp (python39Packages.yt-dlp)
- yt-dlp-light (python39Packages.yt-dlp-light)
- tartube-yt-dlp

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/tools/misc/yt-dlp/default.nix:1:8:
```
  |
1 | { lib, fetchurl, buildPythonPackage
  |        ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/misc/yt-dlp/default.nix:50:0:
```
   |
50 |     description = "Command-line tool to download videos from YouTube.com and other sites (youtube-dl fork)";
   | ^
```
--------

Result of `nixpkgs-review pr 135536` at 288b36f8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- python38Packages.yt-dlp
- python38Packages.yt-dlp-light
- yt-dlp (python39Packages.yt-dlp)
- yt-dlp-light (python39Packages.yt-dlp-light)
- tartube-yt-dlp

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/misc/yt-dlp/default.nix:50:0:
```
   |
50 |     description = "Command-line tool to download videos from YouTube.com and other sites (youtube-dl fork)";
   | ^
```
