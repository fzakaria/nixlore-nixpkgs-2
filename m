From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.lib.makePackageSet: all-cabal-hashes can be a directory
Date: Wed, 24 Aug 2022 17:58:34 +0000
Message-ID: <188203.rc954117309@nixpkgs.nixlore.dev>
In-Reply-To: <188203.patch.3b964cd562fe@nixpkgs.nixlore.dev>
References: <188203@nixpkgs.nixlore.dev> <188203.patch.3b964cd562fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188203#discussion_r954117309
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
> @@ -137,9 +137,15 @@ let
>      '';
>  
>    all-cabal-hashes-component = name: version: buildPackages.runCommand "all-cabal-hashes-component-${name}-${version}" {} ''

Would you be able to add a comment about what `all-cabal-hashes-component` does?  As well as what it returns?

Also, it would be nice to add a comment to the `all-cabal-hashes` argument at the top of this file that it can either be a tarball, or just a directory.

Also, just curious, but how are you making use of this?
