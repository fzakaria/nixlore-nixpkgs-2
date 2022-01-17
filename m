From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xxh: init at 0.8.8
Date: Mon, 17 Jan 2022 10:00:51 +0000
Message-ID: <147189.rc785804886@nixpkgs.nixlore.dev>
In-Reply-To: <147189.patch.45db27da2ee6@nixpkgs.nixlore.dev>
References: <147189@nixpkgs.nixlore.dev> <147189.patch.45db27da2ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147189#discussion_r785804886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29219,6 +29219,9 @@ with pkgs;
>      gtk = gtk2;
>    };
>  
> +  xxh = with python3Packages; toPythonApplication xxh;
> +
> +
>    kodiPackages = recurseIntoAttrs (kodi.packages);

```suggestion

  kodiPackages = recurseIntoAttrs (kodi.packages);
```
