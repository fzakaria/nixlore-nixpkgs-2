From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.lxqt-config: fix path of base.lst from xkeyboard-config
Date: Mon, 03 Jan 2022 23:17:06 +0000
Message-ID: <152345.rc777749440@nixpkgs.nixlore.dev>
In-Reply-To: <152345.rc776342927@nixpkgs.nixlore.dev>
References: <152345@nixpkgs.nixlore.dev> <152345.rc776342927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152345#discussion_r777749440
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/lxqt-config/default.nix b/pkgs/desktops/lxqt/lxqt-config/default.nix
> @@ -44,6 +45,7 @@ mkDerivation rec {
>      libkscreen
>      liblxqt
>      libqtxdg
> +    xkeyboard_config

Any dependency, Nix doesn't have the concept of what is a binary file or not.
