From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:06:53 +0000
Message-ID: <126993.rc652837651@nixpkgs.nixlore.dev>
In-Reply-To: <126993.patch.1e9b4f583408@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.patch.1e9b4f583408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r652837651
X-GitHub-Login: SuperSandro2000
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

This should use fetchFromGitHub.
