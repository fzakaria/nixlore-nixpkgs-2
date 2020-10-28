From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aldo: 0.7.7 -> 0.7.8
Date: Wed, 28 Oct 2020 14:35:03 +0000
Message-ID: <99444.rc513494263@nixpkgs.nixlore.dev>
In-Reply-To: <99444.rc513438388@nixpkgs.nixlore.dev>
References: <99444@nixpkgs.nixlore.dev> <99444.rc513438388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99444#discussion_r513494263
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/aldo/default.nix b/pkgs/applications/radio/aldo/default.nix
> @@ -1,14 +1,19 @@
> -{ stdenv, fetchurl, libao }:
> +{ stdenv, fetchgit, libao, autoreconfHook }:
>  
> -stdenv.mkDerivation rec {

Ah, not a style I see often. Thanks for explaining!
