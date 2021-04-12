From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdlpop: init at 1.21
Date: Mon, 12 Apr 2021 10:38:16 +0000
Message-ID: <109146.rc611516471@nixpkgs.nixlore.dev>
In-Reply-To: <109146.rc603348548@nixpkgs.nixlore.dev>
References: <109146@nixpkgs.nixlore.dev> <109146.rc603348548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109146#discussion_r611516471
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

Oh okay. README.md specifically mentions v3. But you are right!
