From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhexen2: init at 1.5.9
Date: Fri, 02 Apr 2021 23:50:02 +0000
Message-ID: <118368.rc606509822@nixpkgs.nixlore.dev>
In-Reply-To: <118368.patch.32b1dddd1835@nixpkgs.nixlore.dev>
References: <118368@nixpkgs.nixlore.dev> <118368.patch.32b1dddd1835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118368#discussion_r606509822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/uhexen2/default.nix b/pkgs/games/uhexen2/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    description = "A cross-platform port of Hexen II game";
> +    longDescription = "
> +    Hammer of Thyrion (uHexen2) is a cross-platform port of Raven Software's Hexen II source.
> +    It is based on an older linux port, Anvil of Thyrion.
> +    HoT includes countless bug fixes, improved music, sound and video modes, opengl improvements,
> +    support for many operating systems and architectures, and documentation among many others.";
> +    homepage = "http://uhexen2.sourceforge.net/";
> +    license = licenses.gpl2;

gpl2Only or gpl2Plus?
