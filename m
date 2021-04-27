From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unbreak haskellPackages.HTF
Date: Tue, 27 Apr 2021 11:15:41 +0000
Message-ID: <120849.rc621109907@nixpkgs.nixlore.dev>
In-Reply-To: <120849.patch.6fdd9922e532@nixpkgs.nixlore.dev>
References: <120849@nixpkgs.nixlore.dev> <120849.patch.6fdd9922e532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120849#discussion_r621109907
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -3486,6 +3486,28 @@ self: {
>         broken = true;
>       }) {};
>  
> +  "ConClusion" = callPackage

Could you rebase this branch on the `haskell-updates` branch?  We try to have all haskell-related changes go to that branch.

Also, if you rebase on `haskell-updates`, I'm guessing you can drop all the changes from `hackage-packages.nix`, since they should already be available on that branch?
