From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 14 Dec 2023 09:12:09 +0000
Message-ID: <234651.rc1426440237@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1426000418@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1426000418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1426440237
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -404,4 +405,96 @@ rec {
> [...]
> +    it is passed a function, or when it is passed an overlay-style function in
> +    `overrideAttrs`.
> +
> +    Instead of composing new `mkDerivation`-like build helpers using normal
> +    function composition, `extendMkDerivation` makes sure that the returned
> +    build helper supports such first class recursion like `mkDerivation` does.
> +
> +    the base build helper by changing the input arguments. The choice of the

This one is no longer relevent and should be deleted. It's the remaining of https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-1837269743.
