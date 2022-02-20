From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-bluetooth: fix transposition error
Date: Sun, 20 Feb 2022 10:46:54 +0000
Message-ID: <161040.rc810605631@nixpkgs.nixlore.dev>
In-Reply-To: <161040.patch.38e7680dd061@nixpkgs.nixlore.dev>
References: <161040@nixpkgs.nixlore.dev> <161040.patch.38e7680dd061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161040#discussion_r810605631
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-bluetooth/default.nix b/pkgs/desktops/gnome/core/gnome-bluetooth/default.nix
> @@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      homepage = "https://help.gnome.org/users/gnome-bluetooth/stable/index.html.en";
> -    description = "Application that let you manage Bluetooth in the GNOME destkop";
> +    description = "Application that let you manage Bluetooth in the GNOME desktop";

Thanks, while at it, could you also change let → lets?
