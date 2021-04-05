From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Add_=E2=80=9Cplace-cursor-at=E2=80=9D_to_top-le?= =?utf-8?q?vel_packages?=
Date: Mon, 05 Apr 2021 14:19:44 +0000
Message-ID: <118598.rc607114023@nixpkgs.nixlore.dev>
In-Reply-To: <118598.patch.c01ebaabbee4@nixpkgs.nixlore.dev>
References: <118598@nixpkgs.nixlore.dev> <118598.patch.c01ebaabbee4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118598#discussion_r607114023
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16740,6 +16740,9 @@ in
>  
>    pkgdiff = callPackage ../tools/misc/pkgdiff { };
>  
> +  place-cursor-at =
> +    lib.getBin (haskell.lib.justStaticExecutables haskellPackages.place-cursor-at);

I think `getBin` is redundant since the argument does not appear to be a split derivation.
