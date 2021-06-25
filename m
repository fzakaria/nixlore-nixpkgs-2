From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove myself as maintainer from two packages that I don't use
Date: Fri, 25 Jun 2021 14:11:47 +0000
Message-ID: <128088.rc658795416@nixpkgs.nixlore.dev>
In-Reply-To: <128088.rc658795017@nixpkgs.nixlore.dev>
References: <128088@nixpkgs.nixlore.dev> <128088.rc658795017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128088#discussion_r658795416
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/gsconnect/default.nix b/pkgs/desktops/gnome/extensions/gsconnect/default.nix
> @@ -110,7 +110,7 @@ stdenv.mkDerivation rec {
>      description = "KDE Connect implementation for Gnome Shell";
>      homepage = "https://github.com/andyholmes/gnome-shell-extension-gsconnect/wiki";
>      license = licenses.gpl2Plus;
> -    maintainers = with maintainers; [ etu ];
> +    maintainers = teams.gnome;

So the package metadata can be validated.
