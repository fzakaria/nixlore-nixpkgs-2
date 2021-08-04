From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: 0.9.0 -> 0.9.2
Date: Wed, 04 Aug 2021 20:35:09 +0000
Message-ID: <132279.rc682940319@nixpkgs.nixlore.dev>
In-Reply-To: <132279.rc682697718@nixpkgs.nixlore.dev>
References: <132279@nixpkgs.nixlore.dev> <132279.rc682697718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132279#discussion_r682940319
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/mgba/default.nix b/pkgs/misc/emulators/mgba/default.nix
> @@ -59,9 +48,21 @@ in stdenv.mkDerivation rec {
> [...]
> +      genericName = "Game Boy Advance Emulator";
> +      categories = "Game;Emulator;";
> +      startupNotify = "false";
> +    };
> +  in
> +    ''
> +      cp -r ${desktopItem}/share/applications $out/share
> +    '';

Legacy code. I didn't remember to update this at the time.
