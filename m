From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Mon, 15 Aug 2022 13:05:55 +0000
Message-ID: <186564.rc945708254@nixpkgs.nixlore.dev>
In-Reply-To: <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.patch.c6568adb0051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r945708254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xconq/default.nix b/pkgs/games/xconq/default.nix
> @@ -10,8 +10,9 @@ stdenv.mkDerivation rec {
>      sha256 = "1za78yx57mgwcmmi33wx3533yz1x093dnqis8q2qmqivxav51lca";
>    };
>  
> +  nativeBuildInputs = [ makeWrapper ];
>    buildInputs = [ cpio xorgproto libX11 libXmu libXaw libXt tcl tk libXext

```suggestion
  buildInputs = [
    cpio xorgproto libX11 libXmu libXaw libXt tcl tk libXext fontconfig
  ];
```
