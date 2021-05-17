From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposurgeon: 3.44 -> 4.26
Date: Mon, 17 May 2021 17:05:57 +0000
Message-ID: <122854.rc633707478@nixpkgs.nixlore.dev>
In-Reply-To: <122854.patch.374ce1b1af33@nixpkgs.nixlore.dev>
References: <122854@nixpkgs.nixlore.dev> <122854.patch.374ce1b1af33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122854#discussion_r633707478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/reposurgeon/default.nix b/pkgs/applications/version-management/reposurgeon/default.nix
> @@ -1,60 +1,39 @@
> [...]
>      maintainers = with maintainers; [ dfoxfranke ];
>      platforms = platforms.all;
>    };
>  
>    src = fetchurl {
> -    url = "http://www.catb.org/~esr/reposurgeon/reposurgeon-3.44.tar.xz";
> -    sha256 = "0il6hwrsm2qgg0vp5fcjh478y2x4zyw3mx2apcwc7svfj86pf7pn";
> +    url = "http://www.catb.org/~esr/reposurgeon/reposurgeon-4.26.tar.xz";

```suggestion
    url = "http://www.catb.org/~esr/reposurgeon/reposurgeon-${version}.tar.xz";
```
