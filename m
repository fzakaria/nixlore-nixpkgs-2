From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Docs/fix attrsets
Date: Thu, 22 Dec 2022 17:17:18 +0000
Message-ID: <207227.rc1055678737@nixpkgs.nixlore.dev>
In-Reply-To: <207227.patch.5ff21bfc73f5@nixpkgs.nixlore.dev>
References: <207227@nixpkgs.nixlore.dev> <207227.patch.5ff21bfc73f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207227#discussion_r1055678737
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -431,7 +432,7 @@ rec {
>         => { x = "x-foo"; y = "y-bar"; }
>  
>       Type:
> -       mapAttrs :: (String -> Any -> Any) -> AttrSet -> AttrSet
> +       mapAttrs :: (name :: string -> value :: any -> any ) -> AttrSet -> AttrSet

```suggestion
       mapAttrs :: (String -> Any -> Any) -> AttrSet -> AttrSet
```

The convention is to use upper-case types.

And giving names to positional arguments doesn't look right, I think that should be left out.

Same for a lot of other types you added
