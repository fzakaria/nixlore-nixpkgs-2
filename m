From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Package gprbuild, xmlada, gnatcoll-* and properly build ada-mode
Date: Mon, 26 Jul 2021 15:09:53 +0000
Message-ID: <131076.rc676695897@nixpkgs.nixlore.dev>
In-Reply-To: <131076.patch.9bb052f008fb@nixpkgs.nixlore.dev>
References: <131076@nixpkgs.nixlore.dev> <131076.patch.9bb052f008fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131076#discussion_r676695897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15499,6 +15511,24 @@ in
> [...]
> +  gnatcoll-syslog = callPackage ../development/libraries/gnatcoll/bindings.nix { component = "syslog"; };
> +  gnatcoll-zlib = callPackage ../development/libraries/gnatcoll/bindings.nix { component = "zlib"; };
> +
> +  # gnatcoll-db repository
> +  gnatcoll-postgres = callPackage ../development/libraries/gnatcoll/db.nix { component = "postgres"; };
> +  gnatcoll-sql = callPackage ../development/libraries/gnatcoll/db.nix { component = "sql"; };
> +  gnatcoll-sqlite = callPackage ../development/libraries/gnatcoll/db.nix { component = "sqlite"; };
> +  gnatcoll-xref = callPackage ../development/libraries/gnatcoll/db.nix { component = "xref"; };

Should this get its own namespace?
