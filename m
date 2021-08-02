From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uhub: 0.5.0 -> unstable-2019-12-13; rewrite nixos module
Date: Mon, 02 Aug 2021 15:49:55 +0000
Message-ID: <132424.c891133981@nixpkgs.nixlore.dev>
In-Reply-To: <132424@nixpkgs.nixlore.dev>
References: <132424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132424#issuecomment-891133981
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132424` at 6ee30db9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- nixos-install-tools
- uhub

--------

Result of `nixpkgs-review pr 132424` at 6ee30db9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- nixos-install-tools
- uhub

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/servers/uhub/default.nix:34:5:
```
   |
34 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/uhub/default.nix:1:16:
```
  |
1 | { lib, stdenv, fetchpatch, fetchFromGitHub, cmake, openssl, sqlite, pkg-config
  |                ^
```
