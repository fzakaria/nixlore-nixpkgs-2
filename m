From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 00:12:56 +0000
Message-ID: <120009.rc617114523@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.c27b9e0a68bd@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.c27b9e0a68bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617114523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/extractcode/libarchive.nix b/pkgs/development/python-modules/extractcode/libarchive.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cp ${lib.getLib pkgs.lz4}/lib/liblz4.so liblz4-la3511.so.1
> +    cp ${lib.getLib pkgs.lzma}/lib/liblzma.so liblzma-la3511.so.5
> +    cp ${lib.getLib pkgs.zlib}/lib/libz.so libz-la3511.so.1
> +    cp ${lib.getLib pkgs.zstd}/lib/libzstd.so libzstd-la3511.so.1
> +
> +    popd
> +  '';
> +

Missing checkPhase and pythonImportsCheck.
