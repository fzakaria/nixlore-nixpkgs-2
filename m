From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pantheon.evince: init
Date: Sun, 17 Oct 2021 02:46:31 +0000
Message-ID: <140828.rc730342858@nixpkgs.nixlore.dev>
In-Reply-To: <140828.patch.ac6f34a6698d@nixpkgs.nixlore.dev>
References: <140828@nixpkgs.nixlore.dev> <140828.patch.ac6f34a6698d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140828#discussion_r730342858
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/evince/default.nix b/pkgs/desktops/gnome/core/evince/default.nix
> @@ -53,6 +55,12 @@ stdenv.mkDerivation rec {
>      sha256 = "lautDW/urJVg2zq4C6fF6rsf3xyg47PJMzmvBUU6JNg=";
>    };
>  
> +  patches = lib.optionals withPantheon [
> +    # Make this respect dark mode settings from Pantheon
> +    # https://github.com/elementary/evince
> +    ./dark-style.patch

Maybe also make the patch name reflect that it is a pantheon thing.
