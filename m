From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: rename from gnome3
Date: Fri, 07 May 2021 21:24:39 +0000
Message-ID: <122107.rc628538528@nixpkgs.nixlore.dev>
In-Reply-To: <122107.patch.cabf8b054974@nixpkgs.nixlore.dev>
References: <122107@nixpkgs.nixlore.dev> <122107.patch.cabf8b054974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122107#discussion_r628538528
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
> @@ -361,4 +360,7 @@ lib.makeScope pkgs.newScope (self: with self; {
>    mutter328 = throw "Removed as Pantheon is upgraded to mutter334.";
>  
>    gnome-getting-started-docs = throw "Removed in favour of gnome-tour.";
> +
> +  # Added 2021-05-07
> +  gnome3 = self // { recurseForDerivations = false; };

I wonder why we even had this.
