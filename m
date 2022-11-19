From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix splicing in overrideAttrs
Date: Sat, 19 Nov 2022 14:21:09 +0000
Message-ID: <201734.c1320895950@nixpkgs.nixlore.dev>
In-Reply-To: <201734@nixpkgs.nixlore.dev>
References: <201734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201734#issuecomment-1320895950
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some overrides still missing

`pkgsCross.aarch64-multiplatform.nix`:

https://github.com/NixOS/nixpkgs/blob/bc5e0b3dae45d858980cead0cb657a38d1be5e22/pkgs/tools/package-management/nix/default.nix#L14-L20

In the drvs, `--enable-large-config` is gone, as well as a similar pattern for the aws sdk on the lines below the listed ones.
