From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] crawl: 0.29 -> 0.30.1
Date: Fri, 04 Aug 2023 20:19:26 +0000
Message-ID: <245227.rc1284816790@nixpkgs.nixlore.dev>
In-Reply-To: <245227.patch.bd64e7a6e277@nixpkgs.nixlore.dev>
References: <245227@nixpkgs.nixlore.dev> <245227.patch.bd64e7a6e277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245227#discussion_r1284816790
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
> @@ -1,77 +1,118 @@
> [...]
> +, advancecomp
> +, tileMode ? false
> +, enableSound ? tileMode
> +, buildPackages
>  
> -# MacOS / Darwin builds
> +  # MacOS / Darwin builds
>  , darwin ? null

Null arguments should be avoided.
```suggestion
 , darwin
```
