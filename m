From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: format
Date: Sun, 01 Aug 2021 19:36:10 +0000
Message-ID: <132034.rc680555721@nixpkgs.nixlore.dev>
In-Reply-To: <132034.patch.9e3ca9d8ee0e@nixpkgs.nixlore.dev>
References: <132034@nixpkgs.nixlore.dev> <132034.patch.9e3ca9d8ee0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132034#discussion_r680555721
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -62,27 +61,24 @@ stdenv.mkDerivation rec {
>        --subst-var-by libc_bin ${lib.getBin stdenv.cc.libc} \
>        --subst-var-by libc_dev ${lib.getDev stdenv.cc.libc} \
>        --subst-var-by libc_lib ${lib.getLib stdenv.cc.libc}
> -  ''

If you didn't do this one change you could get around the mass rebuild btw
