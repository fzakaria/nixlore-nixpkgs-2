From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Wed, 08 Nov 2023 18:57:36 +0000
Message-ID: <253203.rc1387071390@nixpkgs.nixlore.dev>
In-Reply-To: <253203.rc1323369540@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev> <253203.rc1323369540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#discussion_r1387071390
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/am2rlauncher/default.nix b/pkgs/games/am2rlauncher/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  steam-run,
> +  patchelf,
> +  fetchFromGitHub,
> +  makeDesktopItem }:
> +
> +buildDotnetModule rec {
> +  pname = "AM2RLauncher";
> +  version = "2.3.0";

> `2.3.0-unstable-2023-09-03` does allow the package to build and run

Looking [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming), this seems to be allowed.

> Example: Given a project had its latest releases `2.2` in November 2021, and `3.0` in January 2022, a commit authored on March 15, 2022 for an upcoming bugfix release `2.2.1` would have `version = "2.2-unstable-2022-03-15"`.
