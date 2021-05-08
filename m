From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: rename from gnome3
Date: Sat, 08 May 2021 09:10:39 +0000
Message-ID: <122107.rc628725454@nixpkgs.nixlore.dev>
In-Reply-To: <122107.patch.cabf8b054974@nixpkgs.nixlore.dev>
References: <122107@nixpkgs.nixlore.dev> <122107.patch.cabf8b054974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122107#discussion_r628725454
X-GitHub-Login: maralorn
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

@sternenseemann Do we need to change something so that we don‘t override this?
