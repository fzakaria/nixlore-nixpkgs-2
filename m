From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.junit: init 2.0.2
Date: Tue, 01 Jun 2021 18:57:49 +0000
Message-ID: <125218.rc643403750@nixpkgs.nixlore.dev>
In-Reply-To: <125218.patch.c77fa850179e@nixpkgs.nixlore.dev>
References: <125218@nixpkgs.nixlore.dev> <125218.patch.c77fa850179e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125218#discussion_r643403750
X-GitHub-Login: vbgl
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

This is just a matter of taste, but you don’t have to repeat the `junit_` prefix in the file names (it is already the name of the parent directory).
