From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanagerapplet: 1.18.0 -> 1.20.0
Date: Sun, 14 Mar 2021 01:40:04 +0000
Message-ID: <115415.rc593825961@nixpkgs.nixlore.dev>
In-Reply-To: <115415.rc593825345@nixpkgs.nixlore.dev>
References: <115415@nixpkgs.nixlore.dev> <115415.rc593825345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115415#discussion_r593825961
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/applet/default.nix b/pkgs/tools/networking/network-manager/applet/default.nix
> @@ -81,7 +79,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "https://gitlab.gnome.org/GNOME/network-manager-applet/";
>      description = "NetworkManager control applet for GNOME";
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Only;

Ack, thanks for noting.
