From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Sun, 26 Jun 2022 17:38:08 +0000
Message-ID: <169447.rc906850472@nixpkgs.nixlore.dev>
In-Reply-To: <169447.rc862296097@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev> <169447.rc862296097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#discussion_r906850472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/peazip/default.nix b/pkgs/tools/archivers/peazip/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    mkdir -p $out/bin/res/bin/brotli
> +    ln -s ${brotli}/bin/brotli $out/bin/res/bin/brotli/
> +    mkdir -p $out/bin/res/bin/upx
> +    ln -s ${upx}/bin/upx $out/bin/res/bin/upx/
> +    mkdir -p $out/bin/res/bin/zpaq
> +    ln -s ${zpaq}/bin/zpaq $out/bin/res/bin/zpaq/
> +    mkdir -p $out/bin/res/bin/zstd
> +    ln -s ${zstd}/bin/zstd $out/bin/res/bin/zstd/

> put the executables in `$out/lib/peazip/res/bin`

That would be better than having res in bin.
