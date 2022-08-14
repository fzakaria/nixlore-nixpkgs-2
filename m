From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix build
Date: Sun, 14 Aug 2022 23:32:50 +0000
Message-ID: <181727.rc945357213@nixpkgs.nixlore.dev>
In-Reply-To: <181727.r1072140510@nixpkgs.nixlore.dev>
References: <181727@nixpkgs.nixlore.dev> <181727.r1072140510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181727#discussion_r945357213
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -9,6 +9,7 @@
>  , zlib, minizip, libjpeg, libpng, libtiff, libwebp, libopus
>  , jsoncpp, protobuf, libvpx, srtp, snappy, nss, libevent
>  , alsa-lib
> +, bash

Not used?
