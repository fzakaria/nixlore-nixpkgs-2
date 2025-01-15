From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 15 Jan 2025 18:55:07 +0000
Message-ID: <234651.rc1917192242@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1916806029@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1916806029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1917192242
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -730,4 +732,198 @@ rec {
> [...]
> +    :::
> +  */
> +  extendMkDerivation =
> +    {
> +      transformDrv ? id,
> +      inheritFunctionArgs ? true,
> +    }:
> +    mkDerivationBase: attrsOverlay:

Let's put it into the attribute set, then.
