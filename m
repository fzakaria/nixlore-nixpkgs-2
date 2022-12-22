From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Docs/fix attrsets
Date: Thu, 22 Dec 2022 19:13:14 +0000
Message-ID: <207227.rc1055776747@nixpkgs.nixlore.dev>
In-Reply-To: <207227.rc1055678737@nixpkgs.nixlore.dev>
References: <207227@nixpkgs.nixlore.dev> <207227.rc1055678737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207227#discussion_r1055776747
X-GitHub-Login: hsjobeki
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

Yep had the same thought. I will remove names then from positional arguments.
Still like the names in AttrSet.
