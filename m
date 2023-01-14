From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: begin bringing back haskell documentation to the nixpkgs manual
Date: Sat, 14 Jan 2023 11:42:38 +0000
Message-ID: <126674.rc1070254346@nixpkgs.nixlore.dev>
In-Reply-To: <126674.rc923878994@nixpkgs.nixlore.dev>
References: <126674@nixpkgs.nixlore.dev> <126674.rc923878994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126674#discussion_r1070254346
X-GitHub-Login: sternenseemann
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

Done in 18ea31126f04dd9820430781ade74dd54f9824b5
