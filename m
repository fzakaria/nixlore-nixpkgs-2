From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indilib pkg, added support for aarm64, added snick as maintainer
Date: Mon, 12 Dec 2022 17:55:45 +0000
Message-ID: <202581.rc1046184984@nixpkgs.nixlore.dev>
In-Reply-To: <202581.patch.5c97adb328d4@nixpkgs.nixlore.dev>
References: <202581@nixpkgs.nixlore.dev> <202581.patch.5c97adb328d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202581#discussion_r1046184984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-firmware.nix
> @@ -29,8 +31,24 @@ stdenv.mkDerivation rec {
> [...]
> -    indilib libnova curl cfitsio libusb1 zlib boost gsl gpsd
> -    libjpeg libgphoto2 libraw libftdi1 libdc1394 ffmpeg fftw
> +    indilib
> +    libnova
> +    curl
> +    cfitsio
> +    libusb1
> +    pkg-config

same here and for meta
