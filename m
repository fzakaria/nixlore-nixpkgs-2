From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] widelands: 21 -> 1.0
Date: Tue, 22 Jun 2021 12:52:04 +0000
Message-ID: <127759.rc656189553@nixpkgs.nixlore.dev>
In-Reply-To: <127759.patch.56f2a775849a@nixpkgs.nixlore.dev>
References: <127759@nixpkgs.nixlore.dev> <127759.patch.56f2a775849a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127759#discussion_r656189553
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/widelands/default.nix b/pkgs/games/widelands/default.nix
> @@ -1,52 +1,90 @@
> [...]
> +    SDL2_ttf
> +    boost
> +    curl
> +    glew
> +    icu
> +    libpng
> +    lua
> +    python3

You are sure this does not belong into nativeBuildInputs?
