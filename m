From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Tue, 12 Sep 2023 17:42:02 +0000
Message-ID: <253203.rc1323369418@nixpkgs.nixlore.dev>
In-Reply-To: <253203.r1622809316@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev> <253203.r1622809316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#discussion_r1323369418
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/am2rlauncher/default.nix b/pkgs/games/am2rlauncher/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  xdelta,
> +  file,
> +  busybox,
> +  openjdk,
> +  steam-run,
> +  patchelf,
> +  fetchFromGitHub,
> +  makeDesktopItem }:

I don't usually see the function inputs formatted like this.
Use something like `nixfmt` to format the derivation.
