From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf2nix: init at 0.5.0
Date: Sat, 08 Aug 2020 06:21:05 +0000
Message-ID: <94891.rc467369028@nixpkgs.nixlore.dev>
In-Reply-To: <94891.rc467349047@nixpkgs.nixlore.dev>
References: <94891@nixpkgs.nixlore.dev> <94891.rc467349047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94891#discussion_r467369028
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
> @@ -10,6 +10,8 @@ self: super: {
>    multi-ghc-travis = throw ("haskellPackages.multi-ghc-travis has been renamed"
>      + " to haskell-ci, which is now on hackage");
>  
> +  dconf2nix = self.callPackage ../tools/haskell/dconf2nix { };

I know about the trade-offs but if we think about it, this is a tool for Nix users so I'd expect anyone using it to install it via Nix and not by other means.

OTOH I don't want to maintain a Hackage package, that's why I added myself as a maintainer here.
