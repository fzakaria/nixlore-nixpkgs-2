From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.yt-dlp: 2021.9.2 -> 2021.9.25
Date: Sat, 25 Sep 2021 16:17:21 +0000
Message-ID: <139448.c927143768@nixpkgs.nixlore.dev>
In-Reply-To: <139448@nixpkgs.nixlore.dev>
References: <139448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139448#issuecomment-927143768
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139448` at 99b632b2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- gtk-pipe-viewer
- pipe-viewer
- python38Packages.yt-dlp
- python38Packages.yt-dlp-light
- yt-dlp (python39Packages.yt-dlp)
- yt-dlp-light (python39Packages.yt-dlp-light)
- tartube-yt-dlp

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/misc/yt-dlp/default.nix:60:0:
```
   |
60 |     description = "Command-line tool to download videos from YouTube.com and other sites (youtube-dl fork)";
   | ^
```
--------

Result of `nixpkgs-review pr 139448` at 99b632b2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- gtk-pipe-viewer
- pipe-viewer
- python38Packages.yt-dlp
- python38Packages.yt-dlp-light
- yt-dlp (python39Packages.yt-dlp)
- yt-dlp-light (python39Packages.yt-dlp-light)
- tartube-yt-dlp

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/misc/yt-dlp/default.nix:60:0:
```
   |
60 |     description = "Command-line tool to download videos from YouTube.com and other sites (youtube-dl fork)";
   | ^
```
