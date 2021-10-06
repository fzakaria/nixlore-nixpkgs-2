From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] superTuxKart: 1.2 -> 1.3
Date: Wed, 06 Oct 2021 20:43:10 +0000
Message-ID: <140804.rc723661258@nixpkgs.nixlore.dev>
In-Reply-To: <140804.patch.23dab135572c@nixpkgs.nixlore.dev>
References: <140804@nixpkgs.nixlore.dev> <140804.patch.23dab135572c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140804#discussion_r723661258
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/super-tux-kart/default.nix b/pkgs/games/super-tux-kart/default.nix
> @@ -44,17 +44,19 @@ let
> [...]
> +    # Internal library of STK, nothing to do about it
>      "graphics_utils"
>      # This irrlicht is bundled with cmake
>      # whereas upstream irrlicht still uses
>      # archaic Makefiles, too complicated to switch to.
>      "irrlicht"
>      # Not packaged to this date
> -    "libraqm"

Was removed in 1.2, no need to list it here anymore.

> Replace Fribidi by SheeBidi for RTL support, and remove the dependency to libraqm, by Benau
