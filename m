From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] runescape: init at 2.2.9
Date: Fri, 24 Sep 2021 10:35:45 +0000
Message-ID: <139193.rc715503682@nixpkgs.nixlore.dev>
In-Reply-To: <139193.rc715401711@nixpkgs.nixlore.dev>
References: <139193@nixpkgs.nixlore.dev> <139193.rc715401711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139193#discussion_r715503682
X-GitHub-Login: GRBurst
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

sure, I actually don't care about how it is named :sweat_smile:
