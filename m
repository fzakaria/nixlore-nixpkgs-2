From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libraw: switch the default back to 0.20
Date: Wed, 27 Apr 2022 12:59:28 +0000
Message-ID: <170108.rc859766685@nixpkgs.nixlore.dev>
In-Reply-To: <170108.rc859744340@nixpkgs.nixlore.dev>
References: <170108@nixpkgs.nixlore.dev> <170108.rc859744340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170108#discussion_r859766685
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libraw/default.nix b/pkgs/development/libraries/libraw/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "libraw";
> -  version = "unstable-2021-12-03";
> +  version = "0.20.2.p2";

Correct.  0.20.2 is the closest release.  The ".p2" stands for including two patches/commits by following the corresponding official branch.
