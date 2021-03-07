From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Hercules CI updates
Date: Sun, 07 Mar 2021 14:10:26 +0000
Message-ID: <115330.rc589035831@nixpkgs.nixlore.dev>
In-Reply-To: <115330.rc589035352@nixpkgs.nixlore.dev>
References: <115330@nixpkgs.nixlore.dev> <115330.rc589035352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115330#discussion_r589035831
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/cachix-cnix.patch b/pkgs/development/haskell-modules/patches/cachix-cnix.patch
> @@ -0,0 +1,438 @@
> [...]
> +-    Cachix.Client.Store
> +-    Cachix.Client.Store.Context
> +     Cachix.Client.URI
> +     Cachix.Client.WatchStore
> +     System.Nix.Base32
> + 
> +-  hs-source-dirs:    src
> +-  other-modules:     Paths_cachix

The patch is taken directly from the pull request. I wouldn't have formatted if it wasn't required by their CI. I'd prefer to keep the patch close to the pr.
