From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.shapely: 1.8.2 -> 1.8.4
Date: Sat, 10 Sep 2022 17:58:09 +0000
Message-ID: <190157.rc967684385@nixpkgs.nixlore.dev>
In-Reply-To: <190157.patch.2b6c72e17306@nixpkgs.nixlore.dev>
References: <190157@nixpkgs.nixlore.dev> <190157.patch.2b6c72e17306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190157#discussion_r967684385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
> @@ -44,12 +44,6 @@ buildPythonPackage rec {
>        libgeos_c = GEOS_LIBRARY_PATH;
>        libc = lib.optionalString (!stdenv.isDarwin) "${stdenv.cc.libc}/lib/libc${stdenv.hostPlatform.extensions.sharedLibrary}.6";
>      })
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
