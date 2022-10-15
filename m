From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.2.12 -> 1.2.13
Date: Sat, 15 Oct 2022 18:29:30 +0000
Message-ID: <196167.rc996339755@nixpkgs.nixlore.dev>
In-Reply-To: <196167.patch.017b667099a9@nixpkgs.nixlore.dev>
References: <196167@nixpkgs.nixlore.dev> <196167.patch.017b667099a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196167#discussion_r996339755
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -23,14 +23,14 @@ assert splitStaticOutput -> static;
> [...]
>  
>    src = fetchurl {
>      urls =
>        [ "https://www.zlib.net/fossils/zlib-${version}.tar.gz"  # stable archive path
>          "mirror://sourceforge/libpng/zlib/${version}/zlib-${version}.tar.gz"
>        ];
> -    sha256 = "91844808532e5ce316b3c010929493c0244f3d37593afd6de04f71821d5136d9";
> +    sha256 = "sha256-s6JN6XqP28g1uYMxaVAQMLiXcDG8tUs7OsE3QPhGqzA=";

```suggestion
    hash = "sha256-s6JN6XqP28g1uYMxaVAQMLiXcDG8tUs7OsE3QPhGqzA=";
```

nit :)
