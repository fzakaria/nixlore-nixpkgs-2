From: "Fresheyeball" <Fresheyeball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add build target support
Date: Thu, 29 Apr 2021 17:19:43 +0000
Message-ID: <120249.rc623246686@nixpkgs.nixlore.dev>
In-Reply-To: <120249.rc619773920@nixpkgs.nixlore.dev>
References: <120249@nixpkgs.nixlore.dev> <120249.rc619773920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120249#discussion_r623246686
X-GitHub-Login: Fresheyeball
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

@cdepillabout I admit I am dependant on `callCabal2nix` and don't know how to do what you ask.
