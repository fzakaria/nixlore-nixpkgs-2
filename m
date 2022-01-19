From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnome2.vte: drop with all reverse dependencies
Date: Wed, 19 Jan 2022 16:55:34 +0000
Message-ID: <155048.rc787953165@nixpkgs.nixlore.dev>
In-Reply-To: <155048.patch.fb7eb9e80ce0@nixpkgs.nixlore.dev>
References: <155048@nixpkgs.nixlore.dev> <155048.patch.fb7eb9e80ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155048#discussion_r787953165
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/grip/default.nix b/pkgs/applications/misc/grip/default.nix
> @@ -26,14 +21,9 @@ stdenv.mkDerivation rec {
> [...]
> -    glib
> -    libgnome
> -    libgnomeui
> -    vte
>      curl
>      cdparanoia
>      libid3tag
> -    ncurses

Does it run without ncurses? That's interesting. 

Usually ncurses is at least optional dependency, but you are removing it completely...
