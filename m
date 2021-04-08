From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdlpop: init at 1.21
Date: Thu, 08 Apr 2021 07:34:44 +0000
Message-ID: <109146.rc609400868@nixpkgs.nixlore.dev>
In-Reply-To: <109146.rc597211193@nixpkgs.nixlore.dev>
References: <109146@nixpkgs.nixlore.dev> <109146.rc597211193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109146#discussion_r609400868
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sdlpop/default.nix b/pkgs/games/sdlpop/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    comment     = "An open-source port of Prince of Persia";
> +    categories  = "Game;AdventureGame;";
> +  }) ];
> +
> +  meta = with lib; {
> +    description = "Open-source port of Prince of Persia";
> +    homepage    = "https://github.com/NagyD/SDLPoP";
> +    license     = licenses.gpl3;

gpl3Only. Thanks, fixed in force-push.
