From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrlichtmt: init at 1.9.0mt4; minetest: use irrlichtmt, add deprecation warning aliases for _4
Date: Tue, 05 Apr 2022 20:29:06 +0000
Message-ID: <157623.rc843235503@nixpkgs.nixlore.dev>
In-Reply-To: <157623.rc842355033@nixpkgs.nixlore.dev>
References: <157623@nixpkgs.nixlore.dev> <157623.rc842355033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157623#discussion_r843235503
X-GitHub-Login: DeeUnderscore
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

Mostly to reflect upstream, which currently does not enable it by default. I think their concern is mostly not wanting to pull in another dependency, which is less of a concern here, but I wanted to err on the side of caution.
