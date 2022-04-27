From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Wed, 27 Apr 2022 18:08:02 +0000
Message-ID: <169447.rc860109229@nixpkgs.nixlore.dev>
In-Reply-To: <169447.patch.b043af988c84@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev> <169447.patch.b043af988c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#discussion_r860109229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/peazip/default.nix b/pkgs/tools/archivers/peazip/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    mkdir -p $out/bin/res/bin/upx
> +    ln -s ${upx}/bin/upx $out/bin/res/bin/upx/
> +    mkdir -p $out/bin/res/bin/zpaq
> +    ln -s ${zpaq}/bin/zpaq $out/bin/res/bin/zpaq/
> +    mkdir -p $out/bin/res/bin/zstd
> +    ln -s ${zstd}/bin/zstd $out/bin/res/bin/zstd/
> +
> +    # $out/share/peazip

```suggestion
```
