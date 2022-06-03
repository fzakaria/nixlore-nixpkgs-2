From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libimobiledevice and friends: upgrade and cleanup
Date: Fri, 03 Jun 2022 15:07:21 +0000
Message-ID: <174072.rc889032960@nixpkgs.nixlore.dev>
In-Reply-To: <174072.patch.de887d4f2c66@nixpkgs.nixlore.dev>
References: <174072@nixpkgs.nixlore.dev> <174072.patch.de887d4f2c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174072#discussion_r889032960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/usbmuxd/default.nix b/pkgs/tools/misc/usbmuxd/default.nix
> @@ -1,23 +1,37 @@
> [...]
> +, libimobiledevice
> +, libusb1
> +}:
>  
>  stdenv.mkDerivation rec {
>    pname = "usbmuxd";
> -  version = "unstable-2021-05-08";
> +  version = "1.1.1+date=2022-04-04";

Please don't invent new version formats.
