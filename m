From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: use PyPI tarball
Date: Sat, 28 Aug 2021 05:42:41 +0000
Message-ID: <136010.c907574680@nixpkgs.nixlore.dev>
In-Reply-To: <136010@nixpkgs.nixlore.dev>
References: <136010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136010#issuecomment-907574680
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136010` at f9d989c1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- python38Packages.yt-dlp
- python38Packages.yt-dlp-light
- yt-dlp (python39Packages.yt-dlp)
- yt-dlp-light (python39Packages.yt-dlp-light)
- tartube-yt-dlp

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/misc/yt-dlp/default.nix:42:0:
```
   |
42 |     description = "Command-line tool to download videos from YouTube.com and other sites (youtube-dl fork)";
   | ^
```
--------

Result of `nixpkgs-review pr 136010` at f9d989c1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- python38Packages.yt-dlp
- python38Packages.yt-dlp-light
- yt-dlp (python39Packages.yt-dlp)
- yt-dlp-light (python39Packages.yt-dlp-light)
- tartube-yt-dlp

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/misc/yt-dlp/default.nix:42:0:
```
   |
42 |     description = "Command-line tool to download videos from YouTube.com and other sites (youtube-dl fork)";
   | ^
```
