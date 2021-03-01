From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix code snippet for installing Agda
Date: Mon, 01 Mar 2021 14:48:27 +0000
Message-ID: <110491.rc584772018@nixpkgs.nixlore.dev>
In-Reply-To: <110491.rc584765079@nixpkgs.nixlore.dev>
References: <110491@nixpkgs.nixlore.dev> <110491.rc584765079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110491#discussion_r584772018
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -65,12 +124,67 @@ A derivation can then be written using `agdaPackages.mkDerivation`. This has sim
> [...]
> +
>  ### Building Agda packages
>  The default build phase for `agdaPackages.mkDerivation` simply runs `agda` on the `Everything.agda` file.
>  If something else is needed to build the package (e.g. `make`) then the `buildPhase` should be overridden.
>  Additionally, a `preBuild` or `configurePhase` can be used if there are steps that need to be done prior to checking the `Everything.agda` file.
>  `agda` and the Agda libraries contained in `buildInputs` are made available during the build phase.
> 
> +For example to generate an `Everything.agda` before checking you could add a `preBuild` phase

I would go for a separate MR.
