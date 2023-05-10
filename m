From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.opam-publish: init at 2.2.0
Date: Wed, 10 May 2023 20:01:48 +0000
Message-ID: <229665.rc1190342689@nixpkgs.nixlore.dev>
In-Reply-To: <229665@nixpkgs.nixlore.dev>
References: <229665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229665#discussion_r1190342689
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1242,6 +1242,8 @@ let
>        inherit (pkgs) unzip;
>      };
>  
> +    opam-publish = callPackage ../development/ocaml-modules/opam-publish { };

Does this really belongs to the `ocamlPackages` sets? i.e., does the behavior of the `opam-publish` binary depend on the version of OCaml that is used to build it?
