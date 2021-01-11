From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koules: init at 1.4
Date: Mon, 11 Jan 2021 01:36:51 +0000
Message-ID: <108990.rc554655647@nixpkgs.nixlore.dev>
In-Reply-To: <108990.patch.03b659b9b25f@nixpkgs.nixlore.dev>
References: <108990@nixpkgs.nixlore.dev> <108990.patch.03b659b9b25f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108990#discussion_r554655647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/koules/default.nix b/pkgs/games/koules/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  src = fetchurl {
> +    url = "https://www.ucw.cz/~hubicka/koules/packages/${name}${version}-src.tar.gz";
> +    sha256 = "06x2wkpns14kii9fxmxbmj5lma371qj00hgl7fc5kggfmzz96vy3";
> +  };
> +
> +  # Debian maintains lots of patches for koules. Let's include all of them.
> +  prePatch = let
> +    debian = fetchurl {

Move this into let in.
