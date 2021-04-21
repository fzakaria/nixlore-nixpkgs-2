From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 00:12:50 +0000
Message-ID: <120009.rc617114496@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.c27b9e0a68bd@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.c27b9e0a68bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617114496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/extractcode/libarchive.nix b/pkgs/development/python-modules/extractcode/libarchive.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cp ${lib.getLib pkgs.libarchive}/lib/libarchive.so libarchive.so
> +    cp ${lib.getLib pkgs.libb2}/lib/libb2.so libb2-la3511.so.1
> +    cp ${lib.getLib pkgs.bzip2}/lib/libbz2.so libbz2-la3511.so.1.0
> +    cp ${lib.getLib pkgs.expat}/lib/libexpat.so libexpat-la3511.so.1
> +    cp ${lib.getLib pkgs.lz4}/lib/liblz4.so liblz4-la3511.so.1
> +    cp ${lib.getLib pkgs.lzma}/lib/liblzma.so liblzma-la3511.so.5
> +    cp ${lib.getLib pkgs.zlib}/lib/libz.so libz-la3511.so.1
> +    cp ${lib.getLib pkgs.zstd}/lib/libzstd.so libzstd-la3511.so.1

```suggestion
    cp ${lib.getLib libarchive}/lib/libarchive.so libarchive.so
    cp ${lib.getLib libb2}/lib/libb2.so libb2-la3511.so.1
    cp ${lib.getLib bzip2}/lib/libbz2.so libbz2-la3511.so.1.0
    cp ${lib.getLib expat}/lib/libexpat.so libexpat-la3511.so.1
    cp ${lib.getLib lz4}/lib/liblz4.so liblz4-la3511.so.1
    cp ${lib.getLib lzma}/lib/liblzma.so liblzma-la3511.so.5
    cp ${lib.getLib zlib}/lib/libz.so libz-la3511.so.1
    cp ${lib.getLib zstd}/lib/libzstd.so libzstd-la3511.so.1
```

Please inherit when pythonPackages with equal names exist.
