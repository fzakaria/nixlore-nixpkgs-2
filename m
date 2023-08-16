From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrysalis: 0.12.0 -> 0.13.2
Date: Wed, 16 Aug 2023 06:09:34 +0000
Message-ID: <247183.rc1295419258@nixpkgs.nixlore.dev>
In-Reply-To: <247183.patch.c5cdffd40a12@nixpkgs.nixlore.dev>
References: <247183@nixpkgs.nixlore.dev> <247183.patch.c5cdffd40a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247183#discussion_r1295419258
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/chrysalis/default.nix b/pkgs/applications/misc/chrysalis/default.nix
> @@ -1,35 +1,42 @@
>  { lib, appimageTools, fetchurl }:
>  
>  let
> +  owner = "keyboardio";
>    pname = "chrysalis";
> -  version = "0.12.0";
> -in appimageTools.wrapAppImage rec {
> +  version = "0.13.2";

add `pname` as well
