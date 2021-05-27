From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell-updates: add documentation for workflow
Date: Thu, 27 May 2021 22:09:52 +0000
Message-ID: <122728.rc641003236@nixpkgs.nixlore.dev>
In-Reply-To: <122728.rc640854400@nixpkgs.nixlore.dev>
References: <122728@nixpkgs.nixlore.dev> <122728.rc640854400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122728#discussion_r641003236
X-GitHub-Login: maralorn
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

Especially since I realized: Merging in master and hitting "eval" on hydra and seeing if anything new happens is really only a matter of a few minutes. I think we can afford to do that on every merge.
