From: "wengxt" <wengxt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Mon, 07 Dec 2020 16:31:43 +0000
Message-ID: <104658.rc537646652@nixpkgs.nixlore.dev>
In-Reply-To: <104658.patch.3dbd3d11e33e@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.patch.3dbd3d11e33e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r537646652
X-GitHub-Login: wengxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-chinese-addons.nix
> @@ -0,0 +1,86 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-udPgyKfIudzS4aXXYiDTjKlcRwm27ity5paCw0y73Sk=";
> +  };
> +
> +  cmakeFlags = [
> +    "-DUSE_WEBKIT=off"
> +    "-DCMAKE_INSTALL_DATADIR=${placeholder "out"}/share"
> +    "-DFEM_LIB_INSTALL_DIR=${placeholder "out"}/lib"

This shouldn't be set, its an temp variable in cmake function.
