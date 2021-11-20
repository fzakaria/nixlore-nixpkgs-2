From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroArchCores: remove, retroarchFull: init, retroarch: use fixed paths on "libretro_info_path"
Date: Sat, 20 Nov 2021 01:46:46 +0000
Message-ID: <146714.rc753617613@nixpkgs.nixlore.dev>
In-Reply-To: <146714.patch.cbcd3d6c8588@nixpkgs.nixlore.dev>
References: <146714@nixpkgs.nixlore.dev> <146714.patch.cbcd3d6c8588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146714#discussion_r753617613
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29124,94 +29124,6 @@ with pkgs;
> [...]
> -      ++ optional (cfg.enableSnes9x or false) snes9x
> -      ++ optional (cfg.enableSnes9x2002 or false) snes9x2002
> -      ++ optional (cfg.enableSnes9x2005 or false) snes9x2005
> -      ++ optional (cfg.enableSnes9x2010 or false) snes9x2010
> -      ++ optional (cfg.enableStella or false) stella
> -      ++ optional (cfg.enableStella2014 or false) stella2014
> -      ++ optional (cfg.enableTGBDual or false) tgbdual
> -      ++ optional (cfg.enableThePowderToy or false) the-powder-toy

I just discovered that this one didn't even work (the correct name is `thepowedertoy`).
