From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.lxqt-config: fix path of base.lst from xkeyboard-config
Date: Mon, 03 Jan 2022 22:50:06 +0000
Message-ID: <152345.rc777741297@nixpkgs.nixlore.dev>
In-Reply-To: <152345.rc776342927@nixpkgs.nixlore.dev>
References: <152345@nixpkgs.nixlore.dev> <152345.rc776342927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152345#discussion_r777741297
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

It should work because as long Nix is concerned, since as long there is a reference to the file Nix itself will not remove the reference (even after a garbage collection).

I don't know if there is a documentation for it. I remember reading it in Nix Pills, but not exactly what chapter.
