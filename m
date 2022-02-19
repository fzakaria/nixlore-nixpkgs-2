From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bada-bib: 0.4.1 -> 0.5.1
Date: Sat, 19 Feb 2022 15:55:32 +0000
Message-ID: <160594.rc810508027@nixpkgs.nixlore.dev>
In-Reply-To: <160594.rc809976246@nixpkgs.nixlore.dev>
References: <160594@nixpkgs.nixlore.dev> <160594.rc809976246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160594#discussion_r810508027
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

The patch has been accepted, do you mind fetchpatch the fix and use `wrapGAppsHook4`?
