From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 02 Dec 2024 16:40:53 +0000
Message-ID: <234651.rc1866196561@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1866196561
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -661,4 +662,196 @@ rec {
> [...]
> +
> +  /**
> +    Like [`extendMkDerivation`](#function-library-lib.customisation.extendMkDerivation),
> +    but accept an argument set adapter instead of an attribute overlay.
> +
> +    The argument set adapter is a function in the form `finalAttrs: args: { ... }`
> +    that returns the fixed attribute set to pass to the base build helper,
> +    instead of a subet of attributes to update.

```suggestion
    instead of a subset of attributes to update.
```
