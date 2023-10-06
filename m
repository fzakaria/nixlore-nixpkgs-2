From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fig2dev: 3.2.8b -> 3.2.9
Date: Fri, 06 Oct 2023 16:47:52 +0000
Message-ID: <259399.rc1348971669@nixpkgs.nixlore.dev>
In-Reply-To: <259399.patch.1dbb5485aa36@nixpkgs.nixlore.dev>
References: <259399@nixpkgs.nixlore.dev> <259399.patch.1dbb5485aa36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259399#discussion_r1348971669
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/fig2dev/default.nix b/pkgs/applications/graphics/fig2dev/default.nix
> @@ -13,11 +13,11 @@
> [...]
>    pname = "fig2dev";
> -  version = "3.2.8b";
> +  version = "3.2.9";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/mcj/fig2dev-${version}.tar.xz";
> -    sha256 = "1jv8rg71dsy00lpg434r5zqs5qrg8mxqvv2gpcjjvmzsm551d2j1";
> +    sha256 = "sha256-FeJGyNE8xy3iXggxQDitUM59Le+pzxr8Fy/X9ZMgkLE=";

(non-blocking)
```suggestion
    hash = "sha256-FeJGyNE8xy3iXggxQDitUM59Le+pzxr8Fy/X9ZMgkLE=";
```
