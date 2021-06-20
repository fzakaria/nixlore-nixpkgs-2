From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Sun, 20 Jun 2021 20:18:46 +0000
Message-ID: <126993.rc654983929@nixpkgs.nixlore.dev>
In-Reply-To: <126993.rc652837651@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.rc652837651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r654983929
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tidyp/default.nix b/pkgs/development/libraries/tidyp/default.nix
> @@ -1,10 +1,11 @@
>  { lib, stdenv, fetchurl }:
>  
>  stdenv.mkDerivation rec {
> -  name = "tidyp-1.04";
> +  pname = "tidyp";
> +  version = "1.04";
>  
>    src = fetchurl {

already exists in packages: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/text/html-tidy/default.nix
not sure what todo about it
