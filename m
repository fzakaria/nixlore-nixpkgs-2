From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:21:44 +0000
Message-ID: <126993.rc652849275@nixpkgs.nixlore.dev>
In-Reply-To: <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.patch.3c12e95ad183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r652849275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/hugs/default.nix b/pkgs/development/interpreters/hugs/default.nix
> @@ -1,11 +1,12 @@
> [...]
> +stdenv.mkDerivation rec {
>  
> -  name = "hugs98-200609";
> +  pname = "hugs98";
> +  version = "2006-09";
>  
>    src = fetchurl {
> -    url = "http://cvs.haskell.org/Hugs/downloads/2006-09/hugs98-Sep2006.tar.gz";

returns 404
