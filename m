From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sketchybar: 2.15.1 -> 2.15.2
Date: Sun, 30 Jul 2023 23:55:26 +0000
Message-ID: <245658.rc1278640485@nixpkgs.nixlore.dev>
In-Reply-To: <245658.patch.c1d8ad53ece0@nixpkgs.nixlore.dev>
References: <245658@nixpkgs.nixlore.dev> <245658.patch.c1d8ad53ece0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245658#discussion_r1278640485
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/sketchybar/default.nix b/pkgs/os-specific/darwin/sketchybar/default.nix
> @@ -34,7 +35,7 @@ stdenv.mkDerivation rec {
>      description = "A highly customizable macOS status bar replacement";
>      homepage = "https://github.com/FelixKratz/SketchyBar";
>      platforms = platforms.darwin;
> -    maintainers = [ maintainers.azuwis ];
> +    maintainers = with maintainers; [ azuwis khaneliman ];

Please split this change into a separate commit, `sketchybar: add khaneliman as maintainer`.
