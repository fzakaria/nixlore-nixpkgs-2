From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-skk: init at 5.0.15
Date: Wed, 05 Apr 2023 02:05:46 +0000
Message-ID: <223819.rc1157935599@nixpkgs.nixlore.dev>
In-Reply-To: <223819.patch.82247b07934e@nixpkgs.nixlore.dev>
References: <223819@nixpkgs.nixlore.dev> <223819.patch.82247b07934e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223819#discussion_r1157935599
X-GitHub-Login: Vonfry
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

> Qt5 (optional), for rule and dictionary configuration UI.

According to the documentation of fcitx5-skk, qtbase is optional with cmake flag `ENABLE_QT`. 

By the way, should be qt6 added as well?
