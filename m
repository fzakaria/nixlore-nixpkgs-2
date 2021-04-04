From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libzip: install man-pages and add optionas for three optional dependencies
Date: Sun, 04 Apr 2021 18:08:36 +0000
Message-ID: <118464.rc606835344@nixpkgs.nixlore.dev>
In-Reply-To: <118464.patch.e1fcfa01bcd5@nixpkgs.nixlore.dev>
References: <118464@nixpkgs.nixlore.dev> <118464.patch.e1fcfa01bcd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118464#discussion_r606835344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libzip/default.nix b/pkgs/development/libraries/libzip/default.nix
> @@ -4,14 +4,21 @@
>  , fetchurl
>  , perl
>  , zlib
> +, groff
> +, withBzip2 ? false
> +, bzip2
> +, withLZMA ? false
> +, lzma

```suggestion
, xz
```

lzma is an alias to xz which is going to be removed soon.
