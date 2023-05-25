From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu: 5.0-18498 -> 5.0-19368
Date: Thu, 25 May 2023 19:35:48 +0000
Message-ID: <233210.rc1205933371@nixpkgs.nixlore.dev>
In-Reply-To: <233210.rc1205930264@nixpkgs.nixlore.dev>
References: <233210@nixpkgs.nixlore.dev> <233210.rc1205930264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233210#discussion_r1205933371
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dolphin-emu/default.nix b/pkgs/applications/emulators/dolphin-emu/default.nix
> @@ -101,7 +101,8 @@ stdenv.mkDerivation rec {
>      libevdev
>      libXext
>      libXrandr
> -    mgba # Derivation doesn't support Darwin
> +    # FIXME: Remove comment on next mgba version
> +    #mgba # Derivation doesn't support Darwin

It already is in a Linux-only block.
