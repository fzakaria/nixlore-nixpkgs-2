From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam/fhsenv.nix: Add libindicator-gtk2 and libdbusmenu-gtk2
Date: Tue, 12 Jul 2022 02:02:25 +0000
Message-ID: <181023.rc918483183@nixpkgs.nixlore.dev>
In-Reply-To: <181023.patch.b924df32660b@nixpkgs.nixlore.dev>
References: <181023@nixpkgs.nixlore.dev> <181023.patch.b924df32660b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181023#discussion_r918483183
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -195,6 +195,8 @@ in buildFHSUserEnv rec {
>      SDL2_ttf
>      SDL2_mixer
>      libappindicator-gtk2
> +    libindicator-gtk2
> +    libdbusmenu-gtk2

Very minor nit that I'm not sure really matters, but maybe these would be better being swapped (so they're alphabetical relative to the other GTK 2 libraries)?
