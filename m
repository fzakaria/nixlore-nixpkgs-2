From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.opam-publish: init at 2.2.0
Date: Wed, 07 Jun 2023 09:47:55 +0000
Message-ID: <229665.rc1221287362@nixpkgs.nixlore.dev>
In-Reply-To: <229665.rc1190342689@nixpkgs.nixlore.dev>
References: <229665@nixpkgs.nixlore.dev> <229665.rc1190342689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229665#discussion_r1221287362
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

Very nice. Thanks. May you squash it with the previous commit?
