From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: updating all-cabal-hashes do not invalidate callHackage
Date: Sat, 15 Oct 2022 23:42:53 +0000
Message-ID: <194753.rc996366719@nixpkgs.nixlore.dev>
In-Reply-To: <194753.r1143236438@nixpkgs.nixlore.dev>
References: <194753@nixpkgs.nixlore.dev> <194753.r1143236438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194753#discussion_r996366719
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/lib/default.nix b/pkgs/development/haskell-modules/lib/default.nix
> @@ -352,4 +352,32 @@ rec {
>    # same package in the (recursive) dependencies of the package being
>    # built. Will delay failures, if any, to compile time.
>    allowInconsistentDependencies = compose.allowInconsistentDependencies;
> +
> +
> +  # Collect all the cabal2nix derivers (i.e. nix file generated from a call
> +  # to cabal2nix) used in a list of package and save this as a link farm.

```suggestion
  # to cabal2nix) used in a list of packages and save them as a link farm.
```
