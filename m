From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 16:06:22 +0000
Message-ID: <126993.rc652837248@nixpkgs.nixlore.dev>
In-Reply-To: <126993.patch.f2e47305ea26@nixpkgs.nixlore.dev>
References: <126993@nixpkgs.nixlore.dev> <126993.patch.f2e47305ea26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126993#discussion_r652837248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wildmidi/default.nix b/pkgs/development/libraries/wildmidi/default.nix
> @@ -1,10 +1,11 @@
>  { lib, stdenv, fetchurl, cmake, alsa-lib, freepats }:
>  
>  stdenv.mkDerivation rec {
> -  name = "wildmidi-0.4.3";
> +  pname = "wildmidi";
> +  version = "0.4.3";
>  
>    src = fetchurl {

This should use fetchFromGitHub.
