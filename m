From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snes9x: 1.61 -> 1.62
Date: Sat, 25 Mar 2023 15:33:55 +0000
Message-ID: <223047.rc1148391779@nixpkgs.nixlore.dev>
In-Reply-To: <223047.patch.989c5aa9eaab@nixpkgs.nixlore.dev>
References: <223047@nixpkgs.nixlore.dev> <223047.patch.989c5aa9eaab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223047#discussion_r1148391779
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/snes9x/default.nix b/pkgs/applications/emulators/snes9x/default.nix
> @@ -29,40 +34,37 @@ stdenv.mkDerivation rec {
> [...]
>      # Doesn't affect non CC builds
>      (fetchpatch {
> -      url = "https://mirror.its.dal.ca/gentoo-portage/games-emulation/snes9x/files/snes9x-1.53-cross-compile.patch";
> -      sha256 = "sha256-ZCmnprimz8PtDIXkB1dYD0oura9icW81yKvJ4coKaDg=";
> +      url = "https://github.com/snes9xgit/snes9x/commit/f39ab408f4151c16d44e45470cc0736ffb2803f8.patch";
> +      hash = "sha256-GMlHBsADEF+rycmEVgpWy220hZwld5D2e8fsYA7HblM=";
>      })
>    ];

Can be removed since we are not using `autoreconfHook` anymore.
