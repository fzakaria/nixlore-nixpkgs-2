From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Mon, 15 Aug 2022 08:46:41 +0000
Message-ID: <186697.rc945534795@nixpkgs.nixlore.dev>
In-Reply-To: <186697.rc945336252@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev> <186697.rc945336252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#discussion_r945534795
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      rm src/quarto-${finalAttrs.version}/bin/tools/esbuild
> +
> +      mv src/quarto-${finalAttrs.version}/bin/* $out/bin
> +      mv src/quarto-${finalAttrs.version}/share/* $out/share
> +
> +      ln -s ${deno.outPath}/bin/deno $out/bin/tools/deno
> +      ln -s ${pandoc.outPath}/bin/pandoc $out/bin/tools/pandoc
> +      ln -s ${esbuild.outPath}/bin/esbuild $out/bin/tools/esbuild

Solved in https://github.com/NixOS/nixpkgs/pull/186697/commits/75b5e47c24b42f5bdef512abcdde0709476aa33a

Yes I can create a patch.
Solved in https://github.com/NixOS/nixpkgs/pull/186697/commits/fb7d200e5a9ddad2219e7ff48882ffdcd87114d1
