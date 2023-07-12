From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Wed, 12 Jul 2023 19:26:59 +0000
Message-ID: <242681.rc1261638272@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1261589855@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1261589855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1261638272
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +, gobject-introspection
> +, openssl
> +, libxml2
> +, pkg-config
> +, wrapGAppsHook4
> +}:
> +let
> +  gi_crystal = crystal.buildCrystalPackage {

Good suggestion, fixed in https://github.com/NixOS/nixpkgs/pull/242681/commits/9c1cd513a09b5380ac72043e690390c54590a6bb
