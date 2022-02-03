From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Merge pull request #155048 from mweinelt/python2-must-die"
Date: Thu, 03 Feb 2022 10:45:06 +0000
Message-ID: <157959.rc798435249@nixpkgs.nixlore.dev>
In-Reply-To: <157959.rc798408437@nixpkgs.nixlore.dev>
References: <157959@nixpkgs.nixlore.dev> <157959.rc798408437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157959#discussion_r798435249
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
> @@ -62,6 +62,12 @@ lib.makeScope pkgs.newScope (self: with self; {
>      autoreconfHook = pkgs.autoreconfHook269;
>    };
>  
> +  vte = callPackage ./desktop/vte { };
> +
> +#### BINDINGS
> +
> +  libglademm = callPackage ./bindings/libglademm { };

This is curious, I reverted the merge commit, maybe something went wrong.
