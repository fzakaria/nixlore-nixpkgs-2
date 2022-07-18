From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: begin bringing back haskell documentation to the nixpkgs manual
Date: Mon, 18 Jul 2022 21:33:34 +0000
Message-ID: <126674.rc923878994@nixpkgs.nixlore.dev>
In-Reply-To: <126674.patch.590f40b174f8@nixpkgs.nixlore.dev>
References: <126674@nixpkgs.nixlore.dev> <126674.patch.590f40b174f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126674#discussion_r923878994
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -1,7 +1,877 @@
> [...]
> +be compiled together.
> +
> +In particular, it is not possible to get the dependencies of a legacy project
> +from nixpkgs or to use a specific stack solver for compiling a project.
> +
> +Now for the actual development environments: By default every derivation built
> +using [`haskellPackages.mkDerivation`](#haskell-mkderivation) exposes an
> +environment suitable for building it interactively as the `env` attribute. For

Can we add a sentence that this a convience attribute better suited for development than the environment the builder uses by default?
