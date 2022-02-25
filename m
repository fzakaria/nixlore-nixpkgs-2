From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add cardano-wallet
Date: Fri, 25 Feb 2022 20:39:42 +0000
Message-ID: <161723.rc815140821@nixpkgs.nixlore.dev>
In-Reply-To: <161723.patch.a71f6dbbf2d5@nixpkgs.nixlore.dev>
References: <161723@nixpkgs.nixlore.dev> <161723.patch.a71f6dbbf2d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161723#discussion_r815140821
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -363,6 +365,39 @@ self: super: {
> [...]
> +  moo = dontCheck super.moo; # tests fail
> +
> +  ekg-core = doJailbreak super.ekg-core;
> +  ekg-json = doJailbreak super.ekg-json;
> +
> +  io-streams-haproxy = doJailbreak super.io-streams-haproxy;
> +
> +  OneTuple = addBuildDepend self.hashable super.OneTuple;

This has been addressed properly in 1aa02b5c3802100dfba899dc63d143521c761b0d and can be dropped.
