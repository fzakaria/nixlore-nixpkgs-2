From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedroid: init at 1.2.1
Date: Fri, 22 Jan 2021 04:29:12 +0000
Message-ID: <110433.rc562381103@nixpkgs.nixlore.dev>
In-Reply-To: <110433.rc562373525@nixpkgs.nixlore.dev>
References: <110433@nixpkgs.nixlore.dev> <110433.rc562373525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110433#discussion_r562381103
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/freedroid/default.nix b/pkgs/games/freedroid/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    comment     = "A clone of the classic game 'Paradroid' on Commodore 64";
> +    categories  = "Game;ArcadeGame;";
> +  }) ];
> +
> +  meta = with lib; {
> +    description = "A clone of the classic game 'Paradroid' on Commodore 64";
> +    homepage    = "https://github.com/ReinhardPrix/FreedroidClassic";
> +    license     = licenses.gpl2;

Oh, I didn't know that `gpl2` was deprecated. Thanks! As far as I can discern, it's gpl2Only. They aren't very explicit about it, but the COPYING file is GPL2.
