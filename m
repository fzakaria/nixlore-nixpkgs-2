From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.junit: init 2.0.2
Date: Tue, 01 Jun 2021 19:12:04 +0000
Message-ID: <125218.rc643412732@nixpkgs.nixlore.dev>
In-Reply-To: <125218.rc643403750@nixpkgs.nixlore.dev>
References: <125218@nixpkgs.nixlore.dev> <125218.rc643403750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125218#discussion_r643412732
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -543,6 +543,10 @@ let
>  
>      jsonm = callPackage ../development/ocaml-modules/jsonm { };
>  
> +    junit = callPackage ../development/ocaml-modules/junit { };
> +    junit_ounit = callPackage ../development/ocaml-modules/junit/junit_ounit.nix { };
> +    junit_alcotest = callPackage ../development/ocaml-modules/junit/junit_alcotest.nix { };
> +

Done.
