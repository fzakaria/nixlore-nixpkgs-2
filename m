From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: begin bringing back haskell documentation to the nixpkgs manual
Date: Mon, 25 Jul 2022 13:59:12 +0000
Message-ID: <126674.rc928918669@nixpkgs.nixlore.dev>
In-Reply-To: <126674.rc923882479@nixpkgs.nixlore.dev>
References: <126674@nixpkgs.nixlore.dev> <126674.rc923882479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126674#discussion_r928918669
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -1,7 +1,877 @@
> [...]
> +
> +As you can see, the environment contains a GHC which is , so it finds all
> +dependencies of `random`. Since nixpkgs only relies on `Setup.hs` for actually
> +building the package, the environment doesn't contain familiar development tools
> +like `cabal-install`. If you have it installed on your system anyway, it will
> +work as expected in the `nix-shell` (as long as you don't use `--pure`).
> +
> +

Noted.
