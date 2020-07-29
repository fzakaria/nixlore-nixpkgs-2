From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qdirstat: 1.6.1 -> 1.7
Date: Wed, 29 Jul 2020 09:29:55 +0000
Message-ID: <94031.rc462166068@nixpkgs.nixlore.dev>
In-Reply-To: <94031.rc462133655@nixpkgs.nixlore.dev>
References: <94031@nixpkgs.nixlore.dev> <94031.rc462133655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94031#discussion_r462166068
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qdirstat/default.nix b/pkgs/applications/misc/qdirstat/default.nix
> @@ -3,7 +3,7 @@
>  , makeWrapper, perlPackages, mkDerivation }:
>  
>  let
> -  version = "1.6.1";
> +  version = "1.7";
>  in mkDerivation rec {

Generally `let ... in` is a bit better way over `rec`. See https://nix.dev/anti-patterns/language.html#rec-expression. But `mkDerivation rec {` is more widely used throw nixpkgs.
