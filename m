From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libraw: switch the default back to 0.20
Date: Thu, 28 Apr 2022 10:00:59 +0000
Message-ID: <170108.rc860708604@nixpkgs.nixlore.dev>
In-Reply-To: <170108.rc859744340@nixpkgs.nixlore.dev>
References: <170108@nixpkgs.nixlore.dev> <170108.rc859744340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170108#discussion_r860708604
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

I don't really care in this case.  What we package is not 0.20.2 anymore, but it's still pretty close.  Version parsing might be useful for vulnerability scanners, but most likely not in this case.
