From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update modsecurity packages
Date: Wed, 08 Dec 2021 15:04:18 +0000
Message-ID: <149591.rc764948809@nixpkgs.nixlore.dev>
In-Reply-To: <149591.rc764925233@nixpkgs.nixlore.dev>
References: <149591@nixpkgs.nixlore.dev> <149591.rc764925233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149591#discussion_r764948809
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -209,10 +209,10 @@ in
> [...]
>        repo = "ModSecurity-nginx";
> -      rev = "v1.0.1";
> -      sha256 = "0cbb3g3g4v6q5zc6an212ia5kjjad62bidnkm8b70i4qv1615pzf";
> +      rev = "v1.0.2";
> +      sha256 = "sha256-UXiitc3jZlgXlCsDPS+xEFLNRVgRbn8BCCXUEqAWlII=";
>      };
> -    inputs = [ pkgs.curl pkgs.geoip pkgs.libmodsecurity pkgs.libxml2 pkgs.lmdb pkgs.yajl ];
> +    inputs = [ pkgs.curl pkgs.geoip pkgs.libmodsecurity.dev pkgs.libxml2 pkgs.lmdb pkgs.yajl ];

Don't need to include `dev`?. Can I remove it? There will be no problems with finding the header files  later?
