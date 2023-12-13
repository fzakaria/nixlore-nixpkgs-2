From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 13 Dec 2023 23:52:43 +0000
Message-ID: <234651.rc1426001885@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1426001885
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -404,4 +405,96 @@ rec {
> [...]
> +
> +  /*
> +    Like `extendMkDerivation`, but additionally accepts a function
> +    to be applied to the result derivation.
> +
> +    :::{.note}
> +    The derivation modification function *modify* should take care of
> +    existing attributes that performs overriding (e.g. `<pkg>.overrideAttrs`),

```suggestion
    existing attributes that perform overriding (e.g. `<pkg>.overrideAttrs`),
```
I'm not sure what you want to say here though. What does "take care" and "perform overriding" mean here?
