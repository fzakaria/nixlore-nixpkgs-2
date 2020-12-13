From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Sun, 13 Dec 2020 02:35:35 +0000
Message-ID: <104658.rc541826614@nixpkgs.nixlore.dev>
In-Reply-To: <104658.rc537646652@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.rc537646652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r541826614
X-GitHub-Login: poscat0x04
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

Yeah, they are not necessary after recent updates.
