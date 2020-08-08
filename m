From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf2nix: init at 0.5.0
Date: Sat, 08 Aug 2020 11:57:15 +0000
Message-ID: <94891.rc467458058@nixpkgs.nixlore.dev>
In-Reply-To: <94891.rc467349047@nixpkgs.nixlore.dev>
References: <94891@nixpkgs.nixlore.dev> <94891.rc467349047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94891#discussion_r467458058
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

I might consider it in the long run if this doesn't work out but for now I just want to make it available on Nixpkgs as a top-level package, so the PR must exist regardless of being on Hackage or not.

I looked at the definition of [vaultenv](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/haskell/vaultenv/default.nix) to have an idea about how to package it but it's also my first time doing it so I'm not really sure what else I'm missing. I'll have a look at Spago too :+1:
