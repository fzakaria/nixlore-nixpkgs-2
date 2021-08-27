From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.dropbox: 11.16.0 -> 11.18.0
Date: Fri, 27 Aug 2021 10:04:40 +0000
Message-ID: <135856.c907085651@nixpkgs.nixlore.dev>
In-Reply-To: <135856@nixpkgs.nixlore.dev>
References: <135856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135856#issuecomment-907085651
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135856` at 41564319 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- git-annex-remote-dbx
- maestral (python39Packages.maestral)
- maestral-gui
- python38Packages.dropbox
- python38Packages.maestral
- python39Packages.dropbox

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/dropbox/default.nix:29:5:
```
   |
29 |     maintainers = with maintainers; [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 135856` at 41564319 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- git-annex-remote-dbx
- maestral (python39Packages.maestral)
- maestral-gui
- python38Packages.dropbox
- python38Packages.maestral
- python39Packages.dropbox

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/dropbox/default.nix:29:5:
```
   |
29 |     maintainers = with maintainers; [ ];
   |     ^
```
