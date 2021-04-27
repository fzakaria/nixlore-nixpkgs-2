From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Unbreak haskellPackages.HTF
Date: Tue, 27 Apr 2021 12:47:02 +0000
Message-ID: <120849.rc621173815@nixpkgs.nixlore.dev>
In-Reply-To: <120849.rc621109907@nixpkgs.nixlore.dev>
References: <120849@nixpkgs.nixlore.dev> <120849.rc621109907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120849#discussion_r621173815
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -3486,6 +3486,28 @@ self: {
>         broken = true;
>       }) {};
>  
> +  "ConClusion" = callPackage

Done.
