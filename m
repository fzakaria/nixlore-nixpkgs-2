From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ounit2: 2.2.6 -> 2.2.7
Date: Mon, 27 Mar 2023 00:18:57 +0000
Message-ID: <222524.rc1148681544@nixpkgs.nixlore.dev>
In-Reply-To: <222524.rc1148616687@nixpkgs.nixlore.dev>
References: <222524@nixpkgs.nixlore.dev> <222524.rc1148616687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222524#discussion_r1148681544
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/junit/ounit.nix b/pkgs/development/ocaml-modules/junit/ounit.nix
> @@ -3,7 +3,9 @@
>  buildDunePackage ({
>    pname = "junit_ounit";
>  
> -  inherit (junit) src version meta useDune2;
> +  inherit (junit) src version meta;
> +
> +  duneVersion = "3";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/ocaml/dune.nix#L42
