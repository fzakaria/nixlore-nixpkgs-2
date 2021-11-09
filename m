From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmw: 0.46 -> 0.47
Date: Tue, 09 Nov 2021 14:19:41 +0000
Message-ID: <144798.rc745660278@nixpkgs.nixlore.dev>
In-Reply-To: <144798.patch.36e16d6979be@nixpkgs.nixlore.dev>
References: <144798@nixpkgs.nixlore.dev> <144798.patch.36e16d6979be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144798#discussion_r745660278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
> @@ -13,56 +13,75 @@
> [...]
> +    ];
>    });
>  
>  in
>  mkDerivation rec {
> -  version = "0.46.0";
> +  version = "0.47.0";
>    pname = "openmw";

```suggestion
  pname = "openmw";
  version = "0.47.0";
```
