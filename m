From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell-updates: add documentation for workflow
Date: Sun, 30 May 2021 04:21:13 +0000
Message-ID: <122728.rc642016389@nixpkgs.nixlore.dev>
In-Reply-To: <122728.rc640853392@nixpkgs.nixlore.dev>
References: <122728@nixpkgs.nixlore.dev> <122728.rc640853392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122728#discussion_r642016389
X-GitHub-Login: cdepillabout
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

I improved this explanation in 6b80742d4da.
