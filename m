From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] haskell-updates: add documentation for workflow
Date: Thu, 27 May 2021 18:05:56 +0000
Message-ID: <122728.rc640855391@nixpkgs.nixlore.dev>
In-Reply-To: <122728.patch.95e7f2642543@nixpkgs.nixlore.dev>
References: <122728@nixpkgs.nixlore.dev> <122728.patch.95e7f2642543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122728#discussion_r640855391
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
> @@ -0,0 +1,229 @@
> [...]
> +    channel would never be prevented from progressing because of needing to
> +    wait for rebuilding Haskell packages.
> +
> +    In order to make sure that there are a minimal number of rebuilds after
> +    merging `haskell-updates` into `master`, `master` should occasionally be
> +    merged into the `haskell-updates` branch.
> +
> +    This is especially important after `staging` is merged into `master`, since

```suggestion
    This is especially important after `staging-next` is merged into `master`, since
```
