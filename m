From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spigot: init at 20200101
Date: Wed, 15 Jul 2020 13:35:37 +0000
Message-ID: <90061.rc455055999@nixpkgs.nixlore.dev>
In-Reply-To: <90061.rc454644737@nixpkgs.nixlore.dev>
References: <90061@nixpkgs.nixlore.dev> <90061.rc454644737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90061#discussion_r455055999
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/spigot/default.nix b/pkgs/tools/misc/spigot/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchurl
> +, gmp
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "spigot-20200101";
> +  src = fetchurl {
> +    url = "https://www.chiark.greenend.org.uk/~sgtatham/spigot/${name}.b1b0b20.tar.gz";

> This will enable automatic updates.

In what way are they automatic then?
