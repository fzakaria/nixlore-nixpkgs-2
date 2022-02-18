From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bada-bib: 0.4.1 -> 0.5.1
Date: Fri, 18 Feb 2022 12:58:42 +0000
Message-ID: <160594.rc809976246@nixpkgs.nixlore.dev>
In-Reply-To: <160594.patch.87c1d9f92ce3@nixpkgs.nixlore.dev>
References: <160594@nixpkgs.nixlore.dev> <160594.patch.87c1d9f92ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160594#discussion_r809976246
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/bada-bib/default.nix b/pkgs/applications/science/misc/bada-bib/default.nix
> @@ -9,23 +9,23 @@
> [...]
>  , gnome
>  , gobject-introspection
> -, gtk3
> +, gtk4
>  , libxml2
>  , pkg-config
>  , python3Packages
>  , wrapGAppsHook }:

We really want to use `wrapGAppsHook4` for all GTK4 apps :crying_cat_face:
Submitted https://github.com/RogerCrocker/BadaBib/pull/3
