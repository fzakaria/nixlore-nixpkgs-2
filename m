From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add build target support
Date: Fri, 30 Apr 2021 03:38:28 +0000
Message-ID: <120249.rc623567133@nixpkgs.nixlore.dev>
In-Reply-To: <120249.rc619773920@nixpkgs.nixlore.dev>
References: <120249@nixpkgs.nixlore.dev> <120249.rc619773920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120249#discussion_r623567133
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haskell-setBuildTarget/default.nix b/pkgs/test/haskell-setBuildTarget/default.nix
> @@ -0,0 +1,26 @@
> +{ pkgs, haskellPackages }: with pkgs.haskell.lib;
> +
> +
> +let
> +  drv     = haskellPackages.callCabal2nix "haskell-setBuildTarget" ./. {};

@Fresheyeball I added commit a77475b that shows what I was trying to say.

If you take a look at this and agree this looks alright, I think this should be okay to be merged in.
