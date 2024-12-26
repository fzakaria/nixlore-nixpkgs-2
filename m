From: "dot-file" <dot-file@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at 0.19.2
Date: Thu, 26 Dec 2024 13:45:03 +0000
Message-ID: <166081.rc1897933352@nixpkgs.nixlore.dev>
In-Reply-To: <166081.rc838029269@nixpkgs.nixlore.dev>
References: <166081@nixpkgs.nixlore.dev> <166081.rc838029269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166081#discussion_r1897933352
X-GitHub-Login: dot-file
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

> valve folder should be in the same directory where is xash3d located. 

You can just set the XASH3D_BASEDIR variable. To make execution easier you can make a wrapper script that will load this variable from a config file and then run xash3d
