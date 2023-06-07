From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pot: 0.5.0 -> 1.1.0
Date: Wed, 07 Jun 2023 13:57:27 +0000
Message-ID: <236405.rc1221649258@nixpkgs.nixlore.dev>
In-Reply-To: <236405.patch.2b1055556f90@nixpkgs.nixlore.dev>
References: <236405@nixpkgs.nixlore.dev> <236405.patch.2b1055556f90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236405#discussion_r1221649258
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pot/default.nix b/pkgs/applications/misc/pot/default.nix
> @@ -93,12 +96,15 @@ stdenv.mkDerivation rec {
> [...]
> +    # dbus
>      gtk3
>      libsoup
>      libayatana-appindicator
>      openssl
>      webkitgtk
>      xdotool
> +    # xorg.libxcb

Why adding those comments here?
