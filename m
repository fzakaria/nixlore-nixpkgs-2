From: "barinov274" <barinov274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at 0.19.2
Date: Wed, 30 Mar 2022 09:30:07 +0000
Message-ID: <166081.rc838328208@nixpkgs.nixlore.dev>
In-Reply-To: <166081.rc838029269@nixpkgs.nixlore.dev>
References: <166081@nixpkgs.nixlore.dev> <166081.rc838029269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166081#discussion_r838328208
X-GitHub-Login: barinov274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xash3d/default.nix b/pkgs/games/xash3d/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +, cmake
> +, pkg-config
> +, SDL2
> +, fontconfig
> +, fetchgit
> +, python3
> +}:
> +{ valve ? throw ''type valve directory for example nix-env --argstr valve "/home/max/valve" -iA xash3d'' } @ args:

https://github.com/FWGS/xash3d/wiki/Building-and-running
valve folder should be in the same directory where is xash3d located. So the only way is to create symlink to this directory. This argument needs for valve directory path
