From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monetdb: 11.45.11 -> 11.45.13
Date: Thu, 02 Feb 2023 23:44:00 +0000
Message-ID: <214201.rc1095206281@nixpkgs.nixlore.dev>
In-Reply-To: <214201.patch.cd6a98473641@nixpkgs.nixlore.dev>
References: <214201@nixpkgs.nixlore.dev> <214201.patch.cd6a98473641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214201#discussion_r1095206281
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/monetdb/default.nix b/pkgs/servers/sql/monetdb/default.nix
> @@ -1,14 +1,13 @@
> [...]
> -  version = "11.45.11";
> +  version = "11.45.13";
>  
>    src = fetchurl {
> -    url = "https://dev.monetdb.org/downloads/sources/archive/MonetDB-${version}.tar.bz2";
> -    sha256 = "sha256-0Hme9ohyRuiN9CAZq7SAWGcQxNakiDVWEoL+wt1GsfY=";
> +    url =
> +      "https://dev.monetdb.org/downloads/sources/archive/MonetDB-${version}.tar.bz2";

```suggestion
    url = "https://dev.monetdb.org/downloads/sources/archive/MonetDB-${version}.tar.bz2";
```
