From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 3.4.8 -> 3.5.2
Date: Fri, 25 Feb 2022 16:12:44 +0000
Message-ID: <158191.rc814899335@nixpkgs.nixlore.dev>
In-Reply-To: <158191.patch.c3010a997157@nixpkgs.nixlore.dev>
References: <158191@nixpkgs.nixlore.dev> <158191.patch.c3010a997157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158191#discussion_r814899335
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/tdesktop/tg_owt.nix
> @@ -27,6 +28,7 @@ stdenv.mkDerivation {
>      openh264 usrsctp libevent libvpx
>      libX11 libXtst libXcomposite libXdamage libXext libXrender libXrandr libXi
>      glib abseil-cpp pcre util-linuxMinimal libselinux libsepol pipewire
> +    mesa valgrind libepoxy libglvnd

Where's these from? `valgrind` seems wrong here since it's a debugging or testing tool for memory leaking.

Seems `tg_owt` still builds without `valgrind`.
