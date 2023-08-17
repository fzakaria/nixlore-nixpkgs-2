From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.janestreet: 0.15 -> 0.16
Date: Thu, 17 Aug 2023 14:31:42 +0000
Message-ID: <247022.rc1297311833@nixpkgs.nixlore.dev>
In-Reply-To: <247022.patch.4e17705ac534@nixpkgs.nixlore.dev>
References: <247022@nixpkgs.nixlore.dev> <247022.patch.4e17705ac534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247022#discussion_r1297311833
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -1836,6 +1871,7 @@ in let inherit (pkgs) callPackage; in rec
>    ocamlPackages_latest = ocamlPackages_5_0;
>  
>    ocamlPackages = ocamlPackages_4_14;
> +  ocamlPackages_4_14_janeStreet_0_15 = ocamlPackages_4_14.overrideScope' (self: super: super // super.janeStreet_0_15);

Is this really needed? It does not look right.
