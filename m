From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.gnome-desktop: make deterministic
Date: Mon, 20 Dec 2021 16:51:21 +0000
Message-ID: <151356.rc772521790@nixpkgs.nixlore.dev>
In-Reply-To: <151356.rc772508718@nixpkgs.nixlore.dev>
References: <151356@nixpkgs.nixlore.dev> <151356.rc772508718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151356#discussion_r772521790
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-desktop/default.nix b/pkgs/desktops/gnome/core/gnome-desktop/default.nix
> @@ -75,6 +75,8 @@ stdenv.mkDerivation rec {
>    mesonFlags = [
>      "-Dgtk_doc=true"
>      "-Ddesktop_docs=false"
> +    "-Ddate_in_gnome_version=false"

there is no option for that https://gitlab.gnome.org/GNOME/gnome-desktop/-/blob/master/meson_options.txt

i do not think it is worth the effort to manually sed it
