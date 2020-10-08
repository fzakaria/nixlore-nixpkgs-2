From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsel: 2019-08-21 -> 2020-05-27
Date: Thu, 08 Oct 2020 18:25:47 +0000
Message-ID: <100032.rc501926553@nixpkgs.nixlore.dev>
In-Reply-To: <100032.rc501905249@nixpkgs.nixlore.dev>
References: <100032@nixpkgs.nixlore.dev> <100032.rc501905249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100032#discussion_r501926553
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xsel/default.nix b/pkgs/tools/misc/xsel/default.nix
> @@ -1,15 +1,14 @@
> [...]
> +{ stdenv, lib, fetchFromGitHub, libX11, autoreconfHook }:
>  
>  stdenv.mkDerivation {
> -  pname = "xsel-unstable";
> -
> -  version = "2019-08-21";
> +  pname = "xsel";
> +  version = "unstable-2020-05-27";

Oh, my bad. I thought it was prefered the other way around.
