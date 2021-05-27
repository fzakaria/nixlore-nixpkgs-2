From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell-updates: add documentation for workflow
Date: Thu, 27 May 2021 18:04:10 +0000
Message-ID: <122728.rc640853392@nixpkgs.nixlore.dev>
In-Reply-To: <122728.patch.95e7f2642543@nixpkgs.nixlore.dev>
References: <122728@nixpkgs.nixlore.dev> <122728.patch.95e7f2642543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122728#discussion_r640853392
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
> @@ -0,0 +1,229 @@
> [...]
> +from the list before continuing.  After saving and exiting the editor, the
> +following will happen:
> +
> +- packages from the list will be added to
> +  [`configuration-hackage2nix/broken.yaml`](configuration-hackage2nix/broken.yaml)
> +- `hackage-packages.nix` will be regenerated
> +- the
> +  [`configuration-hackage2nix/transitive-broken.yaml`](configuration-hackage2nix/transitive-broken.yaml)

This file plus the distinction direct failure transitive failure should be explained here, I think.
