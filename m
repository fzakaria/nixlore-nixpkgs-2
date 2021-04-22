From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Thu, 22 Apr 2021 17:10:17 +0000
Message-ID: <120009.rc618592967@nixpkgs.nixlore.dev>
In-Reply-To: <120009.rc617363933@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.rc617363933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r618592967
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/extractcode/libarchive.nix b/pkgs/development/python-modules/extractcode/libarchive.nix
> @@ -0,0 +1,49 @@
> [...]
> +    cp ${lib.getLib libarchive}/lib/libarchive.so libarchive.so
> +    cp ${lib.getLib libb2}/lib/libb2.so libb2-la3511.so.1
> +    cp ${lib.getLib bzip2}/lib/libbz2.so libbz2-la3511.so.1.0
> +    cp ${lib.getLib expat}/lib/libexpat.so libexpat-la3511.so.1
> +    cp ${lib.getLib lz4}/lib/liblz4.so liblz4-la3511.so.1
> +    cp ${lib.getLib lzma}/lib/liblzma.so liblzma-la3511.so.5
> +    cp ${lib.getLib zlib}/lib/libz.so libz-la3511.so.1
> +    cp ${lib.getLib zstd}/lib/libzstd.so libzstd-la3511.so.1

There's no difference.

```
$ nix path-info -Sh ./result
/nix/store/2sm76cdmm7nxnn60gw9sdm8anp4lij9i-python3.8-extractcode-libarchive-21.4.4      112.8M
$ nix path-info -Sh ./result
/nix/store/l81z1qhrs4nz5y9ga484qlddh34q6z4w-python3.8-extractcode-libarchive-21.4.4      112.8M
