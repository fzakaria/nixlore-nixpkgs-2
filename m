From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pufferpanel: build frontend from source
Date: Sat, 10 Jun 2023 12:08:45 +0000
Message-ID: <234124.rc1225322027@nixpkgs.nixlore.dev>
In-Reply-To: <234124.rc1219142105@nixpkgs.nixlore.dev>
References: <234124@nixpkgs.nixlore.dev> <234124.rc1219142105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234124#discussion_r1225322027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pufferpanel/default.nix b/pkgs/servers/pufferpanel/default.nix
> @@ -1,43 +1,59 @@
> [...]
> -, pathDeps ? [ ]
> +, applyPatches
> +, buildGoModule
> +, pkgsBuildBuild # buildNpmPackage
> +, makeWrapper
> +, go-swag
>  , nixosTests
> +, pathDeps ? [ ]

Should be alright in my opinion. Changing how the frontent is build as a small chance for breakage anyway.
