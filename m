From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Add a maintainer script for opening a new haskell-updates PR
Date: Sat, 18 Sep 2021 06:23:58 +0000
Message-ID: <138317.rc711518778@nixpkgs.nixlore.dev>
In-Reply-To: <138317.patch.b8b88612ff31@nixpkgs.nixlore.dev>
References: <138317@nixpkgs.nixlore.dev> <138317.patch.b8b88612ff31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138317#discussion_r711518778
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
> @@ -180,24 +153,6 @@ following will happen:
> [...]
> -In order to make sure that there are a minimal number of rebuilds after merging
> -`haskell-updates` into `master`, `master` should occasionally be merged into
> -the `haskell-updates` branch.
> -
> -This is especially important after `staging-next` is merged into `master`,
> -since there is a high chance that this will cause all the Haskell packages to
> -rebuild.
> -

We have a GitHub Action that merges `master` into `haskell-updates` automatically now, so I thought we no longer needed this section.
