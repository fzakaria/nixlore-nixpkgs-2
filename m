From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doomrunner: init at 1.7.2
Date: Sun, 02 Jul 2023 08:13:41 +0000
Message-ID: <240386.rc1249343375@nixpkgs.nixlore.dev>
In-Reply-To: <240386.patch.baf5010b3c35@nixpkgs.nixlore.dev>
References: <240386@nixpkgs.nixlore.dev> <240386.patch.baf5010b3c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240386#discussion_r1249343375
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/doom-ports/doomrunner/default.nix b/pkgs/games/doom-ports/doomrunner/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    name = "DoomRunner";
> +    desktopName = "DoomRunner";
> +    comment = "Preset-oriented graphical launcher of ZDoom and derivatives";
> +    categories = [ "Game" ];
> +    icon = "DoomRunner";
> +    type = "Application";
> +    exec = "DoomRunner";
> +  };

I think this is not necessary to put this part in `let/in` and it can be moved inside `stdenv.mkDerivation`.
