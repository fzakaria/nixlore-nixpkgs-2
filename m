From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Fri, 06 Dec 2024 16:28:20 +0000
Message-ID: <234651.rc1873661669@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1866101056@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1866101056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1873661669
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -661,4 +662,196 @@ rec {
> [...]
> +    or when it is passed an overlay-style function in `overrideAttrs`.
> +
> +    Instead of composing new `stdenv.mkDerivation`-like build helpers
> +    using normal function composition,
> +    `extendMkDerivation` makes sure that the returned build helper
> +    supports such first class recursion like `mkDerivation` does.
> +
> +    `extendMkDerivation` takes an extra attribute set to confgure its behaviour.

Given the preponderance of Europeans in the contributor base, that makes some sense!
