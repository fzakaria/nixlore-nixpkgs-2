From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-boxes: add qemu as dependency
Date: Fri, 04 Jun 2021 23:50:51 +0000
Message-ID: <125744.rc645907783@nixpkgs.nixlore.dev>
In-Reply-To: <125744.patch.795021ada5e7@nixpkgs.nixlore.dev>
References: <125744@nixpkgs.nixlore.dev> <125744.patch.795021ada5e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125744#discussion_r645907783
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/gnome-boxes/default.nix b/pkgs/desktops/gnome/apps/gnome-boxes/default.nix
> @@ -120,7 +121,7 @@ stdenv.mkDerivation rec {
>    ];
>  
>    preFixup = ''
> -    gappsWrapperArgs+=(--prefix PATH : "${lib.makeBinPath [ mtools cdrkit libcdio ]}")
> +    gappsWrapperArgs+=(--prefix PATH : "${lib.makeBinPath [ mtools cdrkit libcdio qemu ]}")

Maybe qemu-utils would be sufficient.
