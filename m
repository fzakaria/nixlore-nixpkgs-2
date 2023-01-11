From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsnake: init at 3.0.1
Date: Wed, 11 Jan 2023 20:55:47 +0000
Message-ID: <206906.rc1067449172@nixpkgs.nixlore.dev>
In-Reply-To: <206906.rc1064398951@nixpkgs.nixlore.dev>
References: <206906@nixpkgs.nixlore.dev> <206906.rc1064398951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206906#discussion_r1067449172
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/nsnake/default.nix b/pkgs/games/nsnake/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  propagatedBuildInputs = [ pkgs.ncurses ];
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = {
> +    description = "ncurses based snake game for the terminal";
> +    homepage = "http://github.com/alexdantas/nSnake";
> +    license = lib.licenses.gpl3Only;

I haven't seen this previously, but when reading the actual license, you are right.
