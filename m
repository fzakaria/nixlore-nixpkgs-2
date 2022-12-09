From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbmuxd2: init at unstable-2022-02-07
Date: Fri, 09 Dec 2022 21:48:55 +0000
Message-ID: <204644.rc1044865930@nixpkgs.nixlore.dev>
In-Reply-To: <204644.patch.5453971b64ed@nixpkgs.nixlore.dev>
References: <204644@nixpkgs.nixlore.dev> <204644.patch.5453971b64ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204644#discussion_r1044865930
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/usbmuxd2/default.nix b/pkgs/tools/misc/usbmuxd2/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +, pkg-config
> +, libimobiledevice
> +, libusb1
> +, avahi
> +, clang
> +}: let
> +
> +  libgeneral = clangStdenv.mkDerivation rec {

Why not move this to top-level?
