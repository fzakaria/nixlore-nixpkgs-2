From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-qt: add support for qt6 applications
Date: Sat, 11 Jun 2022 14:45:33 +0000
Message-ID: <174218.rc895033710@nixpkgs.nixlore.dev>
In-Reply-To: <174218.patch.79b8d186a8d1@nixpkgs.nixlore.dev>
References: <174218@nixpkgs.nixlore.dev> <174218.patch.79b8d186a8d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174218#discussion_r895033710
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
> @@ -32,6 +32,7 @@ in {
>          GTK_IM_MODULE = "fcitx";
>          QT_IM_MODULE = "fcitx";
>          XMODIFIERS = "@im=fcitx";
> +        QT_PLUGIN_PATH = [ "${fcitx5Package}/${pkgs.qt6.qtbase.qtPluginPrefix}" ];

does that interfere with qt5 apps ?
