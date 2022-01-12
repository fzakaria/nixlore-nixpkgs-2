From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiphos: 4.1.0 -> 4.2.1
Date: Wed, 12 Jan 2022 20:24:59 +0000
Message-ID: <154796.rc783418322@nixpkgs.nixlore.dev>
In-Reply-To: <154796.patch.869684264137@nixpkgs.nixlore.dev>
References: <154796@nixpkgs.nixlore.dev> <154796.patch.869684264137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154796#discussion_r783418322
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
> @@ -49,7 +49,7 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    gtkhtml = callPackage ./platform/gtkhtml { enchant = pkgs.enchant1; };
>  
> -  gtkhtml4 = callPackage ./platform/gtkhtml/4.x.nix { enchant = pkgs.enchant1; };
> +  gtkhtml4 = callPackage ./platform/gtkhtml/4.x.nix { enchant = pkgs.enchant2; };

Put this modification (the gtkhtml ones) in a separate commit.
