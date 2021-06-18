From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] less: 563 -> 581.2
Date: Fri, 18 Jun 2021 12:39:02 +0000
Message-ID: <127289.c864008444@nixpkgs.nixlore.dev>
In-Reply-To: <127289@nixpkgs.nixlore.dev>
References: <127289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127289#issuecomment-864008444
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127289` at a44dc820 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- ovftool
- spark

  240 packages skipped due to time constraints:

- R
- Sylk
- altair
- android-studio (androidStudioPackages.stable)
- androidStudioPackages.beta
- androidStudioPackages.canary
- androidStudioPackages.dev
- anki-bin
- appimage-run
- apple-music-electron
- ...

  18 packages built successfully:

- awscli
- bash-my-aws
- flutter (flutterPackages.stable)
- git-recent
- git-remote-codecommit
- gitRepo
- home-manager
- iceshelf
- less
- nimbo
- patroni
- powershell
- ydiff (python38Packages.ydiff)
- python39Packages.ydiff
- ranger
- ssm-session-manager-plugin
- steam
- unison-ucm

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/less/default.nix:21:5:
```
   |
21 |     license = licenses.gpl3;
   |     ^
```
