From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 13 Dec 2023 23:53:06 +0000
Message-ID: <234651.rc1426002054@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1426002054
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -404,4 +405,96 @@ rec {
> [...]
> +
> +    :::{.note}
> +    The derivation modification function *modify* should take care of
> +    existing attributes that performs overriding (e.g. `<pkg>.overrideAttrs`),
> +    to make the overriding functionality of the result derivation work
> +    as expected.
> +
> +    Modifications that does not respect such attributes include

```suggestion
    Modifications that do not respect such attributes include
```
