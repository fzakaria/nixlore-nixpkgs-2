From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hheretic: init at 0.2.3
Date: Thu, 27 Jul 2023 01:36:06 +0000
Message-ID: <245626.rc1275638046@nixpkgs.nixlore.dev>
In-Reply-To: <245626.rc1275635871@nixpkgs.nixlore.dev>
References: <245626@nixpkgs.nixlore.dev> <245626.rc1275635871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245626#discussion_r1275638046
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hheretic/default.nix b/pkgs/games/hheretic/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  buildInputs = [
> +    SDL
> +    SDL_mixer
> +  ];
> +
> +  strictDeps = true;
> +  enableParallelBuilding = true;

Yes it doesn't seem to build with multiple cores unless I specifically specify this, just double checked on my machine.
