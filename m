From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Updates
Date: Sat, 08 Jul 2023 22:29:48 +0000
Message-ID: <242179.rc1257381450@nixpkgs.nixlore.dev>
In-Reply-To: <242179.r1520821465@nixpkgs.nixlore.dev>
References: <242179@nixpkgs.nixlore.dev> <242179.r1520821465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242179#discussion_r1257381450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/bsnes/ares/default.nix b/pkgs/applications/emulators/bsnes/ares/default.nix
> @@ -80,17 +76,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  meta = {
>      homepage = "https://ares-emu.net";
>      description = "Open-source multi-system emulator with a focus on accuracy and preservation";
> -    license = licenses.isc;
> -    maintainers = with maintainers; [ Madouura AndersonTorres ];
> -    platforms = platforms.unix;
> +    license = lib.licenses.isc;
> +    maintainers = with lib.maintainers; [ Madouura AndersonTorres ];

There is no difference between those two and using with lib here is not an anti pattern.
