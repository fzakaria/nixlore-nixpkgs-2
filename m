From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Fri, 25 Aug 2023 17:40:05 +0000
Message-ID: <249464.rc1305959989@nixpkgs.nixlore.dev>
In-Reply-To: <249464.patch.d0bec347c4b2@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.patch.d0bec347c4b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1305959989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -68,7 +68,8 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      # upstream issue 12941 (attempted to upstream, but appreciably unacceptable)
> -    ./writable.patch
> +    ./patches/writable.patch
> +    ./patches/runtime_stock_data_path.patch

```suggestion
    ./writable.patch
    ./runtime_stock_data_path.patch
```
we don't need to move the files into a subdirectory
