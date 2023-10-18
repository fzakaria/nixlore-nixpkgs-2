From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Wed, 18 Oct 2023 21:29:37 +0000
Message-ID: <250633.rc1364562417@nixpkgs.nixlore.dev>
In-Reply-To: <250633.rc1362748831@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.rc1362748831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1364562417
X-GitHub-Login: jue89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -1,75 +1,38 @@
> [...]
>  
> +let
> +  base = callPackage ./base.nix { };
> +in
>  stdenv.mkDerivation rec {
> -  pname = "horizon-eda";
> -  version = "2.5.0";
> +  inherit (base) pname version src meta CASROOT;

I hope I understood your suggestion correctly? Let me know if this needs further adjustments.
