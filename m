From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openra: 20190314 -> 20230225
Date: Mon, 20 Mar 2023 00:25:45 +0000
Message-ID: <220888.rc1141511993@nixpkgs.nixlore.dev>
In-Reply-To: <220888.patch.f315e8f66812@nixpkgs.nixlore.dev>
References: <220888@nixpkgs.nixlore.dev> <220888.patch.f315e8f66812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220888#discussion_r1141511993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra_2019/default.nix b/pkgs/games/openra_2019/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    The `openra` package is just an alias to `openraPackages.engines.release`,
> +    and just provides the mods included in the source code of the engine.
> +    Additional engines or mods can be added with `openraPackages.buildOpenRAEngine` (function around `engine.nix`)
> +    and `openraPackages.buildOpenRAMod` (function around `mod.nix`), respectively.
> +*/
> +pkgs:
> +
> +with pkgs.lib;

pkgs should not be used as an input and inside of nixpkgs pkgs.lib should also not be used
