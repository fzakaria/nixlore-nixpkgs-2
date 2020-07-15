From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spigot: init at 20200101
Date: Wed, 15 Jul 2020 14:23:44 +0000
Message-ID: <90061.rc455091556@nixpkgs.nixlore.dev>
In-Reply-To: <90061.patch.a15778c1e0e7@nixpkgs.nixlore.dev>
References: <90061@nixpkgs.nixlore.dev> <90061.patch.a15778c1e0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90061#discussion_r455091556
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/spigot/default.nix b/pkgs/tools/misc/spigot/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, ncurses
> +, halibut
> +, perl
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "spigot";
> +  version = "b1b0b20";

That's a bit misleading, I think. This is the `rev`, not the version. The version should still be `20200101`.
