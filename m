From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zod: 2011-03-18 -> 2011-09-06
Date: Thu, 20 May 2021 00:29:52 +0000
Message-ID: <123180.rc635667358@nixpkgs.nixlore.dev>
In-Reply-To: <123180.rc633661514@nixpkgs.nixlore.dev>
References: <123180@nixpkgs.nixlore.dev> <123180.rc633661514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123180#discussion_r635667358
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/zod/default.nix b/pkgs/games/zod/default.nix
> @@ -1,46 +1,105 @@
> [...]
> +      zod_map_editor
> +      zod_assets
> +    ];
> +    meta = with lib; {
> +      description = "Multiplayer remake of ZED";
> +      homepage = "http://zod.sourceforge.net/";
> +      maintainers = with maintainers; [ zeri ];
> +      license = lib.licenses.gpl3Plus; /* Says the website */

Still relevant.
