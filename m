From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gnome.mutter:_fixup_color-device:_Don't_create_?= =?utf-8?q?profiles_from_obvious_g=E2=80=A6?=
Date: Sat, 24 Sep 2022 21:41:27 +0000
Message-ID: <192831.rc979319876@nixpkgs.nixlore.dev>
In-Reply-To: <192831.patch.2015f5a64853@nixpkgs.nixlore.dev>
References: <192831@nixpkgs.nixlore.dev> <192831.patch.2015f5a64853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192831#discussion_r979319876
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/mutter/default.nix b/pkgs/desktops/gnome/core/mutter/default.nix
> @@ -153,7 +174,7 @@ let self = stdenv.mkDerivation rec {
>      libdir = "${self}/lib/mutter-11";
>  
>      tests = {
> -      libdirExists = runCommand "mutter-libdir-exists" {} ''
> +      libdirExists = runCommand "mutter-libdir-exists" { } ''

opse, my editor auto formatted this, will fix
