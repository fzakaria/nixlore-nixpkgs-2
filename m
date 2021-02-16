From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-autoar: 0.2.4 -> 0.3.0
Date: Tue, 16 Feb 2021 21:37:29 +0000
Message-ID: <113326.rc577155014@nixpkgs.nixlore.dev>
In-Reply-To: <113326.patch.58c379c19e9e@nixpkgs.nixlore.dev>
References: <113326@nixpkgs.nixlore.dev> <113326.patch.58c379c19e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113326#discussion_r577155014
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-autoar/default.nix b/pkgs/desktops/gnome-3/misc/gnome-autoar/default.nix
> @@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      platforms = platforms.linux;
>      maintainers = teams.gnome.members;
> -    license = licenses.lgpl21;
> +    license = licenses.lgpl21Only;

Looks like lgpl21Plus to me

https://gitlab.gnome.org/GNOME/gnome-autoar/-/blob/0.3.0/gnome-autoar/gnome-autoar.h#L9
