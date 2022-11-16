From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.extlib: 1.7.8 -> 1.7.9
Date: Wed, 16 Nov 2022 12:37:01 +0000
Message-ID: <201481.rc1023939562@nixpkgs.nixlore.dev>
In-Reply-To: <201481.patch.7e73ef46020f@nixpkgs.nixlore.dev>
References: <201481@nixpkgs.nixlore.dev> <201481.patch.7e73ef46020f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201481#discussion_r1023939562
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -965,6 +969,9 @@ let
>      then callPackage ../development/ocaml-modules/expat { }
>      else callPackage ../development/ocaml-modules/expat/0.9.nix { };
>  
> +    # For backwards compatibilty
> +    ocaml_extlib = extlib;

When will this alias be removed? I suggest to remove it now.
