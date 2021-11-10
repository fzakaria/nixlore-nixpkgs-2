From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/development: rename name to pname&version part 3
Date: Wed, 10 Nov 2021 12:39:32 +0000
Message-ID: <145265.rc746547758@nixpkgs.nixlore.dev>
In-Reply-To: <145265.patch.7678aa30b4f0@nixpkgs.nixlore.dev>
References: <145265@nixpkgs.nixlore.dev> <145265.patch.7678aa30b4f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145265#discussion_r746547758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/2.8.nix b/pkgs/development/tools/build-managers/cmake/2.8.nix
> @@ -27,11 +39,14 @@ stdenv.mkDerivation rec {
> [...]
> +        name = "FindFreetype-2.5.patch";
> +        url = "https://public.kitware.com/Bug/file/4660/0001-Support-finding-freetype2-using-pkg-config.patch";
> +        sha256 = "136z63ff83hnwd247cq4m8m8164pklzyl5i2csf5h6wd8p01pdkj";
> +      })
> +    ] ++
>      # Don't search in non-Nix locations such as /usr, but do search in our libc.
>      [ ./search-path-2.8.patch ] ++
>      optional (stdenv.hostPlatform != stdenv.buildPlatform) (fetchurl {

Please fix line 74 https://gist.github.com/GrahamcOfBorg/b8644a926f36da8bcae0e50218f9fc08
