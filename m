From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Sun, 30 May 2021 14:01:39 +0000
Message-ID: <124315.rc642081168@nixpkgs.nixlore.dev>
In-Reply-To: <124315.rc642078976@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.rc642078976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r642081168
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
> @@ -71,6 +71,7 @@ in rec {
>        nohotcorner = throw "gnomeExtensions.nohotcorner removed since 2019-10-09: Since 3.34, it is a part of GNOME Shell configurable through GNOME Tweaks.";
>        mediaplayer = throw "gnomeExtensions.mediaplayer deprecated since 2019-09-23: retired upstream https://github.com/JasonLG1979/gnome-shell-extensions-mediaplayer/blob/master/README.md";
>        remove-dropdown-arrows = throw "gnomeExtensions.remove-dropdown-arrows removed since 2021-05-25: The extensions has not seen an update sine GNOME 3.34. Furthermore, the functionality it provides is obsolete as of GNOME 40.";
> +      topicons-plus = throw "gnomeExtensions.topicons-plus removed since 2021-25-29: Upstream has abandoned it";

I will continue maintaining it. Unfortunately, there are still applications that still use the legacy X11 tray and won't work with appindicator.
