From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.gnome-desktop: make deterministic
Date: Mon, 20 Dec 2021 16:33:48 +0000
Message-ID: <151356.rc772508718@nixpkgs.nixlore.dev>
In-Reply-To: <151356.patch.acb62658663b@nixpkgs.nixlore.dev>
References: <151356@nixpkgs.nixlore.dev> <151356.patch.acb62658663b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151356#discussion_r772508718
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-desktop/default.nix b/pkgs/desktops/gnome/core/gnome-desktop/default.nix
> @@ -75,6 +75,8 @@ stdenv.mkDerivation rec {
>    mesonFlags = [
>      "-Dgtk_doc=true"
>      "-Ddesktop_docs=false"
> +    "-Ddate_in_gnome_version=false"

Nit: Is it possible to set the date somehow? I'd prefer if it embedded `SOURCE_DATE_EPOCH`.
