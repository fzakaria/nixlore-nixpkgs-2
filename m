From: "mcbeth" <mcbeth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spigot: init at 20200101
Date: Wed, 15 Jul 2020 14:30:01 +0000
Message-ID: <90061.rc455096690@nixpkgs.nixlore.dev>
In-Reply-To: <90061.rc455092206@nixpkgs.nixlore.dev>
References: <90061@nixpkgs.nixlore.dev> <90061.rc455092206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90061#discussion_r455096690
X-GitHub-Login: mcbeth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/spigot/default.nix b/pkgs/tools/misc/spigot/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, gmp
> +, ncurses
> +, halibut
> +, perl
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "spigot";

If I do that, then I get 
/nix/store/dy356955k1bvwvvq5878hsfdxgyvjcpz-spigot-20200101-20200101

Which really doesn't seem right.  I'm guessing "name" by default is "${pname}-${version}"?
