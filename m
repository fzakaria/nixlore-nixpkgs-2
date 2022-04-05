From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrlichtmt: init at 1.9.0mt4; minetest: use irrlichtmt, add deprecation warning aliases for _4
Date: Tue, 05 Apr 2022 05:13:29 +0000
Message-ID: <157623.rc842355033@nixpkgs.nixlore.dev>
In-Reply-To: <157623.patch.c8b56668244a@nixpkgs.nixlore.dev>
References: <157623@nixpkgs.nixlore.dev> <157623.patch.c8b56668244a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157623#discussion_r842355033
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/irrlichtmt/default.nix b/pkgs/development/libraries/irrlichtmt/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +, cmake
> +, zlib
> +, libpng
> +, libjpeg
> +, libGL
> +, libX11
> +, libXxf86vm
> +, withTouchSupport ? false

Any reason why this is optional?
