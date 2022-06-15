From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiscamera: fix build, binaries and udev rules
Date: Wed, 15 Jun 2022 20:04:17 +0000
Message-ID: <177658.rc898371147@nixpkgs.nixlore.dev>
In-Reply-To: <177658.rc897226689@nixpkgs.nixlore.dev>
References: <177658@nixpkgs.nixlore.dev> <177658.rc897226689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177658#discussion_r898371147
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tiscamera/default.nix b/pkgs/os-specific/linux/tiscamera/default.nix
> @@ -65,12 +76,12 @@ stdenv.mkDerivation rec {
> [...]
>    cmakeFlags = [
> -    "-DBUILD_ARAVIS=OFF" # For GigE support. Won't need it as our camera is usb.
> -    "-DBUILD_GST_1_0=ON"
> -    "-DBUILD_TOOLS=ON"
> -    "-DBUILD_V4L2=ON"
> -    "-DBUILD_LIBUSB=ON"
> -    "-DBUILD_TESTS=ON"
> +    "-DTCAM_BUILD_ARAVIS=OFF" # For GigE support. Won't need it as our camera is usb.

> or even better just wait until I get a fully working and tested tiscamera v1

I'm fine with that option, thank you for the explanation!
