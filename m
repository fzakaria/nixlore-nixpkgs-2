From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turtlevcs: init at 0.6
Date: Thu, 02 Nov 2023 21:24:20 +0000
Message-ID: <257062.rc1380796159@nixpkgs.nixlore.dev>
In-Reply-To: <257062.patch.096980bd879c@nixpkgs.nixlore.dev>
References: <257062@nixpkgs.nixlore.dev> <257062.patch.096980bd879c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257062#discussion_r1380796159
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turtle/package.nix b/pkgs/by-name/tu/turtle/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +, gobject-introspection
> +, gtk4
> +, glib
> +, libadwaita
> +, meld
> +, python3
> +, wrapGAppsHook4
> +,

I think it is more common to either drop this last , or do a `, ...`
