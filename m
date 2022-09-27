From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mintestWithMods: add -- Minetest bundled with mods
Date: Tue, 27 Sep 2022 14:26:13 +0000
Message-ID: <189724.rc981319739@nixpkgs.nixlore.dev>
In-Reply-To: <189724.patch.056c80888ecc@nixpkgs.nixlore.dev>
References: <189724@nixpkgs.nixlore.dev> <189724.patch.056c80888ecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189724#discussion_r981319739
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minetest/mods/build-minetest-mod.nix b/pkgs/games/minetest/mods/build-minetest-mod.nix
> @@ -0,0 +1,33 @@
> [...]
> +      namePrefix ? "",
> +      src,
> +      unpackPhase ? "",
> +      configurePhase ? "",
> +      buildPhase ? "",
> +      preInstall ? "",
> +      postInstall ? "",
> +      path ? ".",

what is this for?
