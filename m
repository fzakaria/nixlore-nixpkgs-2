From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] runescape: init at 2.2.9
Date: Fri, 24 Sep 2021 08:02:49 +0000
Message-ID: <139193.rc715401711@nixpkgs.nixlore.dev>
In-Reply-To: <139193.patch.c3a65628794a@nixpkgs.nixlore.dev>
References: <139193@nixpkgs.nixlore.dev> <139193.patch.c3a65628794a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139193#discussion_r715401711
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runescape3/default.nix b/pkgs/games/runescape3/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  , libSM, libXxf86vm, libX11, glib, pango, cairo, gtk2-x11, zlib, openssl
> +  , libpulseaudio
> +  , SDL2, xorg_sys_opengl, libGL
> +}:
> +let
> +
> +  version = "2.2.9";
> +  pname = "runescape-launcher";

Maybe we could rename the folder from `runescape3` to `runescape-launcher` if it makes more sense?
