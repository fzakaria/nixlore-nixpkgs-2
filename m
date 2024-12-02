From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 02 Dec 2024 16:45:16 +0000
Message-ID: <234651.rc1866208938@nixpkgs.nixlore.dev>
In-Reply-To: <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.patch.2439ead79150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1866208938
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
> @@ -151,6 +189,73 @@ let
> [...]
> +      });
> +
> +  helloLocalPlainAttrs = {
> +    inherit (pkgs.hello) pname version src;
> +  };
> +
> +  helloLocalPlainAttrsWithSpecialArg = helloLocalPlainAttrs // {
> +    specialArg = throw "impassiblePredicate: not implemented";

```suggestion
    specialArg = throw "impossiblePredicate: not implemented";
```
