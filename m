From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzfse: use cmake build system
Date: Wed, 19 Aug 2020 05:44:23 +0000
Message-ID: <95779.rc472724783@nixpkgs.nixlore.dev>
In-Reply-To: <95779.patch.d1c2a9ed9761@nixpkgs.nixlore.dev>
References: <95779@nixpkgs.nixlore.dev> <95779.patch.d1c2a9ed9761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95779#discussion_r472724783
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lzfse/default.nix b/pkgs/tools/compression/lzfse/default.nix
> @@ -11,9 +11,9 @@ stdenv.mkDerivation rec {
>      sha256 = "1mfh6y6vpvxsdwmqmfbkqkwvxc0pz2dqqc72c6fk9sbsrxxaghd5";
>    };
>  
> -  makeFlags = [ "INSTALL_PREFIX=$(out)" ];
> +  nativeBuildInputs = [ cmake ];
>  
> -  enableParallelBuilding = false; #bug
> +  enableParallelBuilding = true;

```suggestion
```

Since enabled by default for cmake.
