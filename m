From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Sun, 10 Jan 2021 16:10:45 +0000
Message-ID: <92708.rc554588302@nixpkgs.nixlore.dev>
In-Reply-To: <92708.patch.96d50327bc59@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.patch.96d50327bc59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r554588302
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -35,7 +35,8 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  doCheck = false; # works when not using cmake
> +  doInstallCheck = true;

This should have been part of the libtiff commit
