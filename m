From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: rename from gnome3
Date: Sat, 08 May 2021 09:27:13 +0000
Message-ID: <122107.rc628727081@nixpkgs.nixlore.dev>
In-Reply-To: <122107.rc628725454@nixpkgs.nixlore.dev>
References: <122107@nixpkgs.nixlore.dev> <122107.rc628725454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122107#discussion_r628727081
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -107466,7 +107466,7 @@ self: {
>         platforms = [
>           "aarch64-linux" "armv7l-linux" "i686-linux" "x86_64-linux"
>         ];
> -     }) {inherit (pkgs.gnome3) gnome-keyring; 
> +     }) {inherit (pkgs.gnome) gnome-keyring;

IIRC, it should just find the correct package somehow. https://github.com/NixOS/cabal2nix/blob/master/src/Distribution/Nixpkgs/Haskell/FromCabal.hs
