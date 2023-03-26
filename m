From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ounit2: 2.2.6 -> 2.2.7
Date: Sun, 26 Mar 2023 23:49:45 +0000
Message-ID: <222524.rc1148676398@nixpkgs.nixlore.dev>
In-Reply-To: <222524.rc1148616687@nixpkgs.nixlore.dev>
References: <222524@nixpkgs.nixlore.dev> <222524.rc1148616687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222524#discussion_r1148676398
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

Have you tested to inherit? I think it will fail.
