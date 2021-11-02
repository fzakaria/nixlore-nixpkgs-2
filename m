From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodi.packages.libretro-snes9x: init at 1.60.0.29
Date: Tue, 02 Nov 2021 21:21:02 +0000
Message-ID: <143891.rc741470525@nixpkgs.nixlore.dev>
In-Reply-To: <143891.rc739873223@nixpkgs.nixlore.dev>
References: <143891@nixpkgs.nixlore.dev> <143891.rc739873223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143891#discussion_r741470525
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
> @@ -1,7 +1,11 @@
> -{ lib, newScope, kodi }:
> +{ lib, newScope, kodi, libretro }:
>  
>  with lib;
>  
> +let
> +  inherit (libretro) snes9x;
> +in

I'm going to merge this now but if you have any better ideas we can always circle back. As always, thanks for your reviews. They are much appreciated.
