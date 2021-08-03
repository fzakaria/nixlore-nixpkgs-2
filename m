From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xeyes: 1.1.2 -> 1.2.0
Date: Tue, 03 Aug 2021 06:19:57 +0000
Message-ID: <132487.c891567001@nixpkgs.nixlore.dev>
In-Reply-To: <132487@nixpkgs.nixlore.dev>
References: <132487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132487#issuecomment-891567001
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132487` at 273b06dd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- alttab
- xorg.xeyes

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:1929:5:
```
     |
1929 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:1929:5:
```
     |
1929 |     meta.platforms = lib.platforms.unix;
     |     ^
```
--------

Result of `nixpkgs-review pr 132487` at 273b06dd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- alttab
- xorg.xeyes
