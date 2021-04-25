From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.usbip: clarify license
Date: Sun, 25 Apr 2021 21:05:06 +0000
Message-ID: <120640.rc619877942@nixpkgs.nixlore.dev>
In-Reply-To: <120640.patch.fe8de6564ddc@nixpkgs.nixlore.dev>
References: <120640@nixpkgs.nixlore.dev> <120640.patch.fe8de6564ddc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120640#discussion_r619877942
X-GitHub-Login: fabaff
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

The file header says [`GPL-2.0-or-later`](https://github.com/torvalds/linux/blob/master/tools/usb/usbip/src/usbipd.c#L1).

```suggestion
    license = licenses.gpl2Plus;
```
