From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: install literate files
Date: Mon, 01 Jun 2020 12:03:48 +0000
Message-ID: <89245.rc433194883@nixpkgs.nixlore.dev>
In-Reply-To: <89245.patch.e215c3bcac09@nixpkgs.nixlore.dev>
References: <89245@nixpkgs.nixlore.dev> <89245.patch.e215c3bcac09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89245#discussion_r433194883
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -67,7 +67,17 @@ A derivation can then be written using `agdaPackages.mkDerivation`. This has sim
> [...]
> +Additionally, a `preBuild` or `configurePhase` can be used if there are steps that need to be done prior to checking the `Everything.agda` file.
> + `agda` and the Agda libraries contained in `buildInputs` are made available during the build phase.
> + 
> +  ### Install phase
> +The default install phase copies agda source files, agda interface files (`*.agdai`) and `*.agda-lib` files to the output directory.
> +This can be overridden.
> +
> + By default, agda sources are files ending on  `.agda`, or literate agda files ending on `.lagda`, `.lagda.tex`, `.lagda.org`, `.lagda.md`, `.lagda.rst`. The list of recognised agda source extensions can be extended by setting the `extraExtensions` config variable.

```suggestion
By default, agda sources are files ending on  `.agda`, or literate agda files ending on `.lagda`, `.lagda.tex`, `.lagda.org`, `.lagda.md`, `.lagda.rst`. The list of recognised agda source extensions can be extended by setting the `extraExtensions` config variable.
```
