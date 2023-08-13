From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu: 5.0-19368 -> 5.0-19870
Date: Sun, 13 Aug 2023 10:00:35 +0000
Message-ID: <248892.rc1292741532@nixpkgs.nixlore.dev>
In-Reply-To: <248892.patch.59285ada5509@nixpkgs.nixlore.dev>
References: <248892@nixpkgs.nixlore.dev> <248892.patch.59285ada5509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248892#discussion_r1292741532
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dolphin-emu/default.nix b/pkgs/applications/emulators/dolphin-emu/default.nix
> @@ -93,32 +95,33 @@ stdenv.mkDerivation rec {
> [...]
>      miniupnpc
>      minizip-ng
>      openal
>      pugixml
>      qtbase
> +    qtsvg
>      sfml
> -    soundtouch

Dolphin was using the vendored soundtouch regardless ([intentionally](https://github.com/dolphin-emu/dolphin/blob/14a60761983abb0364161eb69d17376d512c0648/CMakeLists.txt#L698-L701)).
