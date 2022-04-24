From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: init at 9.9.0
Date: Sun, 24 Apr 2022 01:57:14 +0000
Message-ID: <169447.rc857053720@nixpkgs.nixlore.dev>
In-Reply-To: <169447.patch.b043af988c84@nixpkgs.nixlore.dev>
References: <169447@nixpkgs.nixlore.dev> <169447.patch.b043af988c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169447#discussion_r857053720
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/peazip/default.nix b/pkgs/tools/archivers/peazip/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +, archiver
> +, brotli
> +, upx
> +, zpaq
> +, zstd
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
mkDerivation rec {
```
