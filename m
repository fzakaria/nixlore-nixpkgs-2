From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpv: 0.4.7 -> 0.5.2
Date: Mon, 15 Mar 2021 19:56:01 +0000
Message-ID: <116462.c799709515@nixpkgs.nixlore.dev>
In-Reply-To: <116462@nixpkgs.nixlore.dev>
References: <116462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116462#issuecomment-799709515
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116462` at c6e28f00 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- plex-mpv-shim

  4 packages built successfully:

- jellyfin-mpv-shim <https://gist.github.com/28bbdb8ad73ac33ebf9acd894229c4fe>
- python38Packages.mpv <https://gist.github.com/9858dd9f8b8ed4b8d66eca8fb8212e2f>
- python39Packages.mpv <https://gist.github.com/52a734d1feab29bf32d8a5101ed365f6>
- sublime-music <https://gist.github.com/6c73e81774d4799cc6eed202522dc47b>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/mpv/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/mpv/default.nix:31:5:
```
   |
31 |     license = licenses.agpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 116462` at c6e28f00 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- plex-mpv-shim

  4 packages built successfully:

- jellyfin-mpv-shim <https://gist.github.com/c492ccded2b8646f1db6c5149bf8da47>
- python38Packages.mpv <https://gist.github.com/5f52075d08f316b6ccacbfedf04e621d>
- python39Packages.mpv <https://gist.github.com/b53fc51eb657d8e887c4da6365975d02>
- sublime-music <https://gist.github.com/37e9642c4b4fbba181328aadf65093d4>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/mpv/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/mpv/default.nix:31:5:
```
   |
31 |     license = licenses.agpl3;
   |     ^
```
