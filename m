From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foo2zjs: add hbpl1 printers support
Date: Fri, 15 Oct 2021 11:32:53 +0000
Message-ID: <139763.rc729741305@nixpkgs.nixlore.dev>
In-Reply-To: <139763.patch.8afdfa9896e2@nixpkgs.nixlore.dev>
References: <139763@nixpkgs.nixlore.dev> <139763.patch.8afdfa9896e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139763#discussion_r729741305
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/foo2zjs/default.nix b/pkgs/misc/drivers/foo2zjs/default.nix
> @@ -38,6 +45,7 @@ stdenv.mkDerivation rec {
>      sed -e "s@/etc/hotplug/usb@$out&@" -i *rules*
>      sed -e "s@/usr@$out@g" -i hplj1020.desktop
>      sed -e "/PRINTERID=/s@=.*@=$out/bin/usb_printerid@" -i hplj1000
> +    echo test

That looks like a temporary debugging command
