From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.usbip: clarify license
Date: Sun, 25 Apr 2021 21:38:54 +0000
Message-ID: <120640.rc619882601@nixpkgs.nixlore.dev>
In-Reply-To: <120640.rc619877942@nixpkgs.nixlore.dev>
References: <120640@nixpkgs.nixlore.dev> <120640.rc619877942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120640#discussion_r619882601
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

Then it looks like a dual-licensed scenario: `license = with licenses; [ gpl2Only gpl2Plus ];`
