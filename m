From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.identify: 1.5.14 -> 1.6.1
Date: Sun, 28 Feb 2021 06:08:00 +0000
Message-ID: <114615.c787402281@nixpkgs.nixlore.dev>
In-Reply-To: <114615@nixpkgs.nixlore.dev>
References: <114615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114615#issuecomment-787402281
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114615` at 196b4ead run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- pre-commit <https://gist.github.com/ca81cfafc1d5a201a3dead30fdd00b64> (python38Packages.pre-commit)
- python37Packages.identify <https://gist.github.com/5b0cd9a36fca8b7b92fa233b796595c6>
- python37Packages.pre-commit <https://gist.github.com/aa1f03fa14c8d18c406e0f2b528d8640>
- python38Packages.identify <https://gist.github.com/836bf3d04730e8a3512414a060c48804>
- python39Packages.identify <https://gist.github.com/1b8c7e5ba9cdb7b335820795d06476e6>
- python39Packages.pre-commit <https://gist.github.com/09098a3f1355bdbb80555352731b6e91>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/identify/default.nix:17:3:
```
   |
17 |   meta = with lib; {
   |   ^
```
