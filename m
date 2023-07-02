From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doomrunner: init at 1.7.2
Date: Sun, 02 Jul 2023 08:12:34 +0000
Message-ID: <240386.rc1249342721@nixpkgs.nixlore.dev>
In-Reply-To: <240386.rc1249100816@nixpkgs.nixlore.dev>
References: <240386@nixpkgs.nixlore.dev> <240386.rc1249100816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240386#discussion_r1249342721
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/doom-ports/doomrunner/default.nix b/pkgs/games/doom-ports/doomrunner/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    comment = "Preset-oriented graphical launcher of ZDoom and derivatives";
> +    categories = [ "Game" ];
> +    icon = "DoomRunner";
> +    type = "Application";
> +    exec = "DoomRunner";
> +  };
> +in
> +stdenv.mkDerivation rec {

Very good idea! Let me share a couple of useful links regarding this:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent example of implementation: https://github.com/NixOS/nixpkgs/compare/17f96f7b978e61576cfe16136eb418f74fab9952..9e6ea843e473d34d4f379b8b0d8ef0425a06defe
