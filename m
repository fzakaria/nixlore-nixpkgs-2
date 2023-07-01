From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monetdb: 11.45.17 -> 11.47.3
Date: Sat, 01 Jul 2023 20:42:45 +0000
Message-ID: <240914.rc1248970971@nixpkgs.nixlore.dev>
In-Reply-To: <240914.patch.21cc07af0355@nixpkgs.nixlore.dev>
References: <240914@nixpkgs.nixlore.dev> <240914.patch.21cc07af0355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240914#discussion_r1248970971
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/monetdb/default.nix b/pkgs/servers/sql/monetdb/default.nix
> @@ -1,14 +1,18 @@
> [...]
> -  version = "11.45.17";
> +  version = "11.47.3";
>  
>    src = fetchurl {
> -    url = "https://dev.monetdb.org/downloads/sources/archive/MonetDB-${version}.tar.bz2";
> -    sha256 = "sha256-sVRNnaklw2mHkTz8Kw6x8uPfdN+I1n1tOjHBslyMpGc=";
> +    url =
> +      "https://dev.monetdb.org/downloads/sources/archive/MonetDB-${finalAttrs.version}.tar.bz2";

```suggestion
    url = "https://dev.monetdb.org/downloads/sources/archive/MonetDB-${finalAttrs.version}.tar.bz2";
```
