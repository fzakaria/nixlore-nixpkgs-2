From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GNOME: clean up old packages
Date: Wed, 26 Oct 2022 15:34:35 +0000
Message-ID: <197884.rc1005847315@nixpkgs.nixlore.dev>
In-Reply-To: <197884.patch.e84c8d685df2@nixpkgs.nixlore.dev>
References: <197884@nixpkgs.nixlore.dev> <197884.patch.e84c8d685df2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197884#discussion_r1005847315
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
> @@ -266,129 +260,12 @@ lib.makeScope pkgs.newScope (self: with self; {
> [...]
> -  mutter334 = throw "Removed as Pantheon is upgraded to mutter338.";
> -
> -  gnome-getting-started-docs = throw "Removed in favour of gnome-tour.";
> +  libgnome-games-support = throw "The ‘gnome.libgnome-games-support’ alias was removed. Please use ‘pkgs.libgnome-games-support’ directly."; # converted to throw on 2022-10-26
> +
> +  gnome-books = throw "The ‘gnome.gnome-books’ was removed as it is broken and abandoned."; # added 2022-10-26
> +  gnome-documents = throw "The ‘gnome.gnome-documents’ was removed as it is broken and abandoned."; # added 2022-10-26
> +  gnome-devel-docs = throw "The ‘gnome.gnome-devel-docs’ was removed it is outdated and no longer relevant."; # added 2022-10-26

nit: s/’ was/’ package was/ ?
```suggestion
  gnome-books = throw "The ‘gnome.gnome-books’ package was removed as it is broken and abandoned."; # added 2022-10-26
  gnome-documents = throw "The ‘gnome.gnome-documents’ package was removed as it is broken and abandoned."; # added 2022-10-26
  gnome-devel-docs = throw "The ‘gnome.gnome-devel-docs’ package was removed as it is outdated and no longer relevant."; # added 2022-10-26
```
