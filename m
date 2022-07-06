From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagainijisho: 1.0.3 -> 1.2.0
Date: Wed, 06 Jul 2022 12:05:37 +0000
Message-ID: <178739.rc914758572@nixpkgs.nixlore.dev>
In-Reply-To: <178739.rc914391941@nixpkgs.nixlore.dev>
References: <178739@nixpkgs.nixlore.dev> <178739.rc914391941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178739#discussion_r914758572
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/tagainijisho/default.nix b/pkgs/applications/office/tagainijisho/default.nix
> @@ -1,16 +1,19 @@
> [...]
> +{ lib, mkDerivation, fetchzip, qtbase, qttools, cmake, sqlite }:
> +mkDerivation rec {
>    pname = "tagainijisho";
> -  version = "1.0.3";
> +  version = "1.2.0";
>  
> -  src = fetchurl {
> +  src = fetchzip {

both should work. idk if one or the other is/should be preferred. I like `fetchzip`, because it gives you a folder for `.src`, but I guess that's just personal preference.
