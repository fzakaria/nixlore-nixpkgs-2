From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.dropbox: use source from git, since it contains documentation
Date: Tue, 31 Aug 2021 19:48:07 +0000
Message-ID: <136291.c909560752@nixpkgs.nixlore.dev>
In-Reply-To: <136291@nixpkgs.nixlore.dev>
References: <136291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136291#issuecomment-909560752
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136291` at 69473d24 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Near pkgs/development/python-modules/dropbox/default.nix:31:5:
```
   |
31 |     maintainers = with maintainers; [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 136291` at 69473d24 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Near pkgs/development/python-modules/dropbox/default.nix:31:5:
```
   |
31 |     maintainers = with maintainers; [ ];
   |     ^
```
