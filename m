From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starruler2: init at 2022-08-30
Date: Thu, 14 Sep 2023 14:59:09 +0000
Message-ID: <242480.rc1326092463@nixpkgs.nixlore.dev>
In-Reply-To: <242480.rc1324863059@nixpkgs.nixlore.dev>
References: <242480@nixpkgs.nixlore.dev> <242480.rc1324863059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242480#discussion_r1326092463
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/starruler2/default.nix b/pkgs/games/starruler2/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # Paths of mods to add.
> +  modPaths ? [],
> +}: let
> +  data = callPackage ./data.nix {};
> +  engine = callPackage ./engine.nix {};
> +in
> +  # The game cannot access files outside the working directory,
> +  # so it cannot access files behind symlinks.

Perfect !
