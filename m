From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] man-db: add support for zstd + fix undeclared runtime deps
Date: Fri, 30 Apr 2021 00:19:22 +0000
Message-ID: <121147.rc623506607@nixpkgs.nixlore.dev>
In-Reply-To: <121147.patch.50794b3d86a7@nixpkgs.nixlore.dev>
References: <121147@nixpkgs.nixlore.dev> <121147.patch.50794b3d86a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121147#discussion_r623506607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
> @@ -1,4 +1,20 @@
> [...]
> +, makeWrapper
> +, pkg-config
> +, stdenv
> +, zstd
> +}:
>  
>  stdenv.mkDerivation rec {
>    name = "man-db-2.9.4";

Maybe we can also switch to pname + version.
