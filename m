From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/top-level: init expression for haskell-updates jobset
Date: Sat, 01 May 2021 22:17:45 +0000
Message-ID: <121407.rc624573700@nixpkgs.nixlore.dev>
In-Reply-To: <121407.rc624567404@nixpkgs.nixlore.dev>
References: <121407@nixpkgs.nixlore.dev> <121407.rc624567404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121407#discussion_r624573700
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -0,0 +1,189 @@
> [...]
> +      name = "haskell-updates-mergeable";
> +      meta = {
> +        description = "Critical packages and tests for a haskell-updates merge";
> +        maintainers = [ lib.maintainers.sternenseemann ];
> +      };
> +      constituents = accumulateDerivations [
> +        # haskell specific tests
> +        jobs.tests.haskell

I just wanted to keep it in the spirit of the original API of `releaseTools.aggregate`.
