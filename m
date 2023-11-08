From: "Miepee" <Miepee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Wed, 08 Nov 2023 18:30:29 +0000
Message-ID: <253203.rc1387043677@nixpkgs.nixlore.dev>
In-Reply-To: <253203.rc1323369489@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev> <253203.rc1323369489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#discussion_r1387043677
X-GitHub-Login: Miepee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/am2rlauncher/default.nix b/pkgs/games/am2rlauncher/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  openjdk,
> +  steam-run,
> +  patchelf,
> +  fetchFromGitHub,
> +  makeDesktopItem }:
> +
> +buildDotnetModule rec {
> +  pname = "AM2RLauncher";

FWIW, i'd personally rather have `am2rlauncher` than `am2r-launcher`. That's also the package name on the AUR.
