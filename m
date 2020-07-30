From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qdirstat: 1.6.1 -> 1.7
Date: Thu, 30 Jul 2020 02:41:54 +0000
Message-ID: <94031.rc462700745@nixpkgs.nixlore.dev>
In-Reply-To: <94031.rc462133655@nixpkgs.nixlore.dev>
References: <94031@nixpkgs.nixlore.dev> <94031.rc462133655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94031#discussion_r462700745
X-GitHub-Login: zowoq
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

> https://github.com/NixOS/nixpkgs/pull/93296#issuecomment-663763561
>
> https://nix.dev/anti-patterns/index.html is an "opinionated guide" that lists several patterns which are still allowed in this repo and some are used in almost all derivations.
>
> See https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293/2 for some discussion on this.
