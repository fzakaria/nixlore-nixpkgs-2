From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xwd: 1.0.7 -> 1.0.8
Date: Tue, 03 Aug 2021 06:22:33 +0000
Message-ID: <132489.c891568324@nixpkgs.nixlore.dev>
In-Reply-To: <132489@nixpkgs.nixlore.dev>
References: <132489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132489#issuecomment-891568324
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132489` at a51c1308 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- nixos-install-tools
- ttygif
- xorg.xwd

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/x11/xorg/default.nix:3324:5:
```
     |
3324 |     meta.platforms = lib.platforms.unix;
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/x11/xorg/default.nix:3324:5:
```
     |
3324 |     meta.platforms = lib.platforms.unix;
     |     ^
```
--------

Result of `nixpkgs-review pr 132489` at a51c1308 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- nixos-install-tools
- ttygif
- xorg.xwd
