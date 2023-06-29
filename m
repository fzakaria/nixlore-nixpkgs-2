From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Udisks 2.10.0
Date: Thu, 29 Jun 2023 10:34:12 +0000
Message-ID: <240403.rc1246446266@nixpkgs.nixlore.dev>
In-Reply-To: <240403.rc1245716975@nixpkgs.nixlore.dev>
References: <240403@nixpkgs.nixlore.dev> <240403.rc1245716975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240403#discussion_r1246446266
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libblockdev/default.nix b/pkgs/development/libraries/libblockdev/default.nix
> @@ -34,8 +27,8 @@ stdenv.mkDerivation rec {
>    ];
>  
>    buildInputs = [
> -    glib udev kmod parted gptfdisk cryptsetup lvm2 dmraid util-linux libbytesize
> -    libndctl nss volume_key libyaml
> +    e2fsprogs glib udev keyutils kmod parted gptfdisk cryptsetup lvm2 dmraid util-linux libbytesize

Removed.
