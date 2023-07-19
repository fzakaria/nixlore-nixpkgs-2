From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: add qt5.qtwayland
Date: Wed, 19 Jul 2023 02:57:39 +0000
Message-ID: <238002.rc1267484233@nixpkgs.nixlore.dev>
In-Reply-To: <238002.patch.50fe7ed8d635@nixpkgs.nixlore.dev>
References: <238002@nixpkgs.nixlore.dev> <238002.patch.50fe7ed8d635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238002#discussion_r1267484233
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mkchromecast/default.nix b/pkgs/applications/networking/mkchromecast/default.nix
> @@ -13,6 +13,7 @@
>  , opusTools
>  , gst_all_1
>  , enableSonos ? true
> +, qt5

```suggestion
, qtwayland
```

use `libsForQt5.callPackage` in `pkgs/top-level/all-packages.nix`
