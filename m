From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: begin bringing back haskell documentation to the nixpkgs manual
Date: Wed, 10 Aug 2022 23:05:02 +0000
Message-ID: <126674.rc942982607@nixpkgs.nixlore.dev>
In-Reply-To: <126674.patch.590f40b174f8@nixpkgs.nixlore.dev>
References: <126674@nixpkgs.nixlore.dev> <126674.patch.590f40b174f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126674#discussion_r942982607
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -1,7 +1,904 @@
> [...]
> +
> +`addBuildDepends list drv`
> +: Adds the `list` of derivations to the `buildDepends` argument for `drv`.
> +
> +`addTestToolDepends list drv`
> +: Adds the `list` of derivations to the `testToolDepends` argument for `drv`.
> +
> +`addPkgConfigDepends list drv`

The `C` in `Config` should be lowercase: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/lib/compose.nix#L167

Ran into this typo when I copy-pasted from the document today.
