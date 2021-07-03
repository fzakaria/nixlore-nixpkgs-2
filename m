From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl: drop the old 0.2 version, make gegl 0.4 default
Date: Sat, 03 Jul 2021 12:15:43 +0000
Message-ID: <129124.rc663358571@nixpkgs.nixlore.dev>
In-Reply-To: <129124.patch.4cea628efbd1@nixpkgs.nixlore.dev>
References: <129124@nixpkgs.nixlore.dev> <129124.patch.4cea628efbd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129124#discussion_r663358571
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
> @@ -339,7 +339,7 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    inherit (pkgs) gnome-user-docs; # added 2019-11-20
>  
> -  inherit (pkgs) gegl_0_4; # added 2019-10-31
> +  inherit (pkgs) gegl; # added 2019-10-31

This was just an alias for compatibility, changing it will remove the alias so we can just remove this altogether.
