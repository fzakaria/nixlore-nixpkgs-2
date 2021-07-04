From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Sun, 04 Jul 2021 13:55:04 +0000
Message-ID: <124315.rc663507984@nixpkgs.nixlore.dev>
In-Reply-To: <124315.patch.bffbf4617a1b@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.patch.bffbf4617a1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r663507984
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
> @@ -26,4 +26,42 @@
> [...]
> +  "clock-override@gnomeshell.kryogenix.org" = "clock-override";
> +  "dash-to-dock@micxgx.gmail.com" = "dash-to-dock";
> +  "dash-to-panel@jderose9.github.com" = "dash-to-panel";
> +  "unredirect@vaina.lt" = "disable-unredirect";
> +  "drawOnYourScreen@abakkk.framagit.org" = "draw-on-your-screen";
> +  "drop-down-terminal@gs-extensions.zzrough.org" = "drop-down-terminal";
> +  "dynamic-panel-transparency@rockon999.github.io" = "dynamic-panel-transparency";
> +  "EasyScreenCast@iacopodeenosee.gmail.com" = "EasyScreenCast";

This was `easyScreenCast` previously. We either need to keep it the same or add an alias.
