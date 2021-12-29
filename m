From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.lxqt-config: fix path of base.lst from xkeyboard-config
Date: Wed, 29 Dec 2021 17:09:50 +0000
Message-ID: <152345.rc776421030@nixpkgs.nixlore.dev>
In-Reply-To: <152345.rc776342927@nixpkgs.nixlore.dev>
References: <152345@nixpkgs.nixlore.dev> <152345.rc776342927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152345#discussion_r776421030
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/lxqt-config/default.nix b/pkgs/desktops/lxqt/lxqt-config/default.nix
> @@ -44,6 +45,7 @@ mkDerivation rec {
>      libkscreen
>      liblxqt
>      libqtxdg
> +    xkeyboard_config

The file `${xkeyboard_config}/share/X11/xkb/rules/base.lst` should be present at runtime. Therefore the package which provides it should be a runtime dependence, right?
