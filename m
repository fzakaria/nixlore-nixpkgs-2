From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: Pass-through CLI args
Date: Sat, 30 Jul 2022 20:26:31 +0000
Message-ID: <162738.rc933885005@nixpkgs.nixlore.dev>
In-Reply-To: <162738.patch.d552e47c2923@nixpkgs.nixlore.dev>
References: <162738@nixpkgs.nixlore.dev> <162738.patch.d552e47c2923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162738#discussion_r933885005
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/starsector/default.nix b/pkgs/games/starsector/default.nix
> @@ -25,6 +26,7 @@ stdenv.mkDerivation rec {
>    ];
>    buildInputs = with xorg; [
>      alsa-lib

`alsa-lib` is not needed
