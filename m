From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zincsearch: 0.3.5 -> 0.4.5, rename from zinc
Date: Thu, 25 May 2023 19:13:51 +0000
Message-ID: <218017.rc1205914926@nixpkgs.nixlore.dev>
In-Reply-To: <218017.patch.196a0c745737@nixpkgs.nixlore.dev>
References: <218017@nixpkgs.nixlore.dev> <218017.patch.196a0c745737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218017#discussion_r1205914926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13826,7 +13826,7 @@ with pkgs;
>  
>    zip = callPackage ../tools/archivers/zip { };
>  
> -  zinc = callPackage ../servers/search/zinc { };
> +  zincsearch = callPackage ../servers/search/zincsearch { };

please add an alias to alias.nix
