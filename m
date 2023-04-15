From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/systems: add UEFI systems for i686, aarch64, x86_64 as examples
Date: Sat, 15 Apr 2023 17:46:36 +0000
Message-ID: <226145.rc1167596864@nixpkgs.nixlore.dev>
In-Reply-To: <226145.patch.de884df79fdf@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev> <226145.patch.de884df79fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145#discussion_r1167596864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lanzaboote/default.nix b/pkgs/tools/misc/lanzaboote/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "83a357eb7c261c82e2fa6412216b3c4f8f0d1d18";
> +    hash = "sha256-jWmTTUejSCa5qO0D/FJMbgXKdFEllRdvA+jG0KX+MfY=";
> +  };
> +  sourceRoot = "source/rust/stub";
> +
> +  cargoHash = "sha256-FlnheCgowYsEHcFMn6k8ESxDuggbO4tNdQlOjUIj7oE=";
> +
> +  # TODO: limit supported platforms to UEFI

Missing the full meta and meta should be last.
