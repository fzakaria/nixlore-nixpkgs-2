From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isl_x_x: fix tarball urls
Date: Wed, 10 Nov 2021 19:22:24 +0000
Message-ID: <144642.rc746917666@nixpkgs.nixlore.dev>
In-Reply-To: <144642.patch.44c8a6bf4d1f@nixpkgs.nixlore.dev>
References: <144642@nixpkgs.nixlore.dev> <144642.patch.44c8a6bf4d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144642#discussion_r746917666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/isl/0.11.1.nix b/pkgs/development/libraries/isl/0.11.1.nix
> @@ -4,7 +4,7 @@ stdenv.mkDerivation {
>    name = "isl-0.11.1"; # CLooG 0.16.3 fails to build with ISL 0.08.
>  
>    src = fetchurl {
> -    url = "https://src.fedoraproject.org/repo/pkgs/gcc/isl-0.11.1.tar.bz2/bce1586384d8635a76d2f017fb067cd2/isl-0.11.1.tar.bz2";
> +    url = "https://libisl.sourceforge.io/isl-0.11.1.tar.bz2";

Please substitute the version.
