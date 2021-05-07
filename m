From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pushbullet: add missing dependency
Date: Fri, 07 May 2021 19:21:20 +0000
Message-ID: <122080.c834715105@nixpkgs.nixlore.dev>
In-Reply-To: <122080@nixpkgs.nixlore.dev>
References: <122080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122080#issuecomment-834715105
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122080` at cf3936f9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pushbullet
- python39Packages.pushbullet

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pushbullet/default.nix:29:3:
```
   |
29 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 122080` at 8934250b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pushbullet
- python39Packages.pushbullet

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pushbullet/default.nix:31:3:
```
   |
31 |   meta = with lib; {
   |   ^
```
