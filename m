From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibcLocales: disable parallelism to restore deterministic locales
Date: Sat, 29 Jul 2023 19:10:17 +0000
Message-ID: <246049.rc1278368695@nixpkgs.nixlore.dev>
In-Reply-To: <246049.patch.43da9e8fff25@nixpkgs.nixlore.dev>
References: <246049@nixpkgs.nixlore.dev> <246049.patch.43da9e8fff25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246049#discussion_r1278368695
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/locales.nix b/pkgs/development/libraries/glibc/locales.nix
> @@ -60,7 +60,11 @@
>        echo SUPPORTED-LOCALES='${toString locales}' > ../glibc-2*/localedata/SUPPORTED
>      '';
>  
> -  enableParallelBuilding = true;
> +  # Currentlt `nixpkgs` way of building lcoales is not compatible with

```suggestion
  # Current `nixpkgs` way of building locales is not compatible with
```
