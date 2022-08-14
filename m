From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Sun, 14 Aug 2022 20:56:02 +0000
Message-ID: <186697.rc945341569@nixpkgs.nixlore.dev>
In-Reply-To: <186697.rc945336291@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.rc945336291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r945341569
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      mkdir -p $out/share
> +
> +      rm src/quarto-${finalAttrs.version}/bin/tools/deno
> +      rm src/quarto-${finalAttrs.version}/bin/tools/pandoc
> +      rm src/quarto-${finalAttrs.version}/bin/tools/esbuild
> +
> +      mv src/quarto-${finalAttrs.version}/bin/* $out/bin
> +      mv src/quarto-${finalAttrs.version}/share/* $out/share

Solved in [152051c1949b0717f59d072330ecc83bccd1fe6e](https://github.com/NixOS/nixpkgs/pull/186697/commits/152051c1949b0717f59d072330ecc83bccd1fe6e)
