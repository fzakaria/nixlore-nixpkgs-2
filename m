From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Fri, 29 Jul 2022 17:51:27 +0000
Message-ID: <182618.rc933496556@nixpkgs.nixlore.dev>
In-Reply-To: <182618.rc933476995@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev> <182618.rc933476995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#discussion_r933496556
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/evolution-data-server/default.nix b/pkgs/desktops/gnome/core/evolution-data-server/default.nix
> @@ -96,7 +99,8 @@ stdenv.mkDerivation rec {
>      sqlite
>      libkrb5
>      openldap
> -    webkitgtk
> +    webkitgtk_4_1
> +    webkitgtk_5_0

Indeed, they are ABI incompatible.
