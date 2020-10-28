From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aldo: 0.7.7 -> 0.7.8
Date: Wed, 28 Oct 2020 13:29:49 +0000
Message-ID: <99444.rc513442354@nixpkgs.nixlore.dev>
In-Reply-To: <99444.rc513438388@nixpkgs.nixlore.dev>
References: <99444@nixpkgs.nixlore.dev> <99444.rc513438388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99444#discussion_r513442354
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/aldo/default.nix b/pkgs/applications/radio/aldo/default.nix
> @@ -1,14 +1,19 @@
> -{ stdenv, fetchurl, libao }:
> +{ stdenv, fetchgit, libao, autoreconfHook }:
>  
> -stdenv.mkDerivation rec {

I prefer to not have recursive attribute sets where variables can be borrowed and used anywhere, it makes the scope more confusing than a let block :)
