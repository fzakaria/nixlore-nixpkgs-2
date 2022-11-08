From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: adjust cubeb dependencies
Date: Tue, 08 Nov 2022 19:46:28 +0000
Message-ID: <200241.rc1017049251@nixpkgs.nixlore.dev>
In-Reply-To: <200241.rc1017030691@nixpkgs.nixlore.dev>
References: <200241@nixpkgs.nixlore.dev> <200241.rc1017030691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200241#discussion_r1017049251
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/duckstation/default.nix b/pkgs/applications/emulators/duckstation/default.nix
> @@ -45,13 +45,12 @@ stdenv.mkDerivation rec {
> [...]
>      libevdev
> -    libpulseaudio
>      libXrandr
>      mesa
>      qtbase
>      vulkan-loader
>      #wayland
> -  ];

The point of this PR wasn't to vendor Cubeb (some of the emulators (like PCSX2) have also done modifications to it). I should have spcified it in the description...
You tested that the libraries don't indeed work if they are not in `LD_LIBRARY_PATH` (for DuckStation specifically)?
