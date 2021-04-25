From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.usbip: clarify license
Date: Sun, 25 Apr 2021 21:11:34 +0000
Message-ID: <120640.rc619878824@nixpkgs.nixlore.dev>
In-Reply-To: <120640.rc619877942@nixpkgs.nixlore.dev>
References: <120640@nixpkgs.nixlore.dev> <120640.rc619877942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120640#discussion_r619878824
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usbip/default.nix b/pkgs/os-specific/linux/usbip/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation {
>    meta = with lib; {
>      homepage = "https://github.com/torvalds/linux/tree/master/tools/usb/usbip";
>      description = "allows to pass USB device from server to client over the network";
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Only;

But some other files in the linux/tools/usb/usbip tree have a GPL-2.0 identifier, like here: https://github.com/torvalds/linux/blob/master/tools/usb/usbip/libsrc/list.h or https://github.com/torvalds/linux/blob/master/tools/usb/usbip/cleanup.sh.
