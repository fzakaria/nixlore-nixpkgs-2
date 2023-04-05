From: "wattmto" <wattmto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-skk: init at 5.0.15
Date: Wed, 05 Apr 2023 23:44:20 +0000
Message-ID: <223819.rc1159136124@nixpkgs.nixlore.dev>
In-Reply-To: <223819.rc1157935599@nixpkgs.nixlore.dev>
References: <223819@nixpkgs.nixlore.dev> <223819.rc1157935599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223819#discussion_r1159136124
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix
> @@ -0,0 +1,52 @@
> [...]
> +, pkg-config
> +, cmake
> +, extra-cmake-modules
> +, gettext
> +, fcitx5
> +, fcitx5-qt
> +, libskk
> +, qtbase

Fixed.

It seems we have to add `fcitx5-qt` in https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/qt6-packages.nix before build `fcitx5-skk` with Qt6.
