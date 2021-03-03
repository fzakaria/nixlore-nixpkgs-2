From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build julia 1.5 on macos
Date: Wed, 03 Mar 2021 08:22:50 +0000
Message-ID: <114855.rc586205554@nixpkgs.nixlore.dev>
In-Reply-To: <114855.patch.8baa92cb1147@nixpkgs.nixlore.dev>
References: <114855@nixpkgs.nixlore.dev> <114855.patch.8baa92cb1147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114855#discussion_r586205554
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.5.nix b/pkgs/development/compilers/julia/1.5.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, fetchurl, fetchzip, fetchFromGitHub
>  # build tools
>  , gfortran, m4, makeWrapper, patchelf, perl, which, python2
> -, cmake
> +, cmake, unzip

+1 to just add this unconditionally
