From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell-updates: add documentation for workflow
Date: Sun, 30 May 2021 04:32:28 +0000
Message-ID: <122728.rc642017226@nixpkgs.nixlore.dev>
In-Reply-To: <122728.rc640854400@nixpkgs.nixlore.dev>
References: <122728@nixpkgs.nixlore.dev> <122728.rc640854400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122728#discussion_r642017226
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
> @@ -0,0 +1,229 @@
> [...]
> +
> +- All Haskell packages that fail to build are correctly marked broken or
> +  transitively broken.
> +- The `maintained` and `mergeable` jobs are passing on Hydra.
> +- The maintainers for any maintained Haskell packages that are newly broken
> +  have been pinged on GitHub and given at least a week to fix their packages.
> +  This is especially important for widely-used packages like `cachix`.
> +

I've rearranged this in adfec8b5e04.  Hopefully it is somewhat more clear now.
