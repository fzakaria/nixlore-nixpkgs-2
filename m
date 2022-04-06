From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koules: init at 1.4
Date: Wed, 06 Apr 2022 12:31:37 +0000
Message-ID: <108990.rc843889592@nixpkgs.nixlore.dev>
In-Reply-To: <108990.rc843373814@nixpkgs.nixlore.dev>
References: <108990@nixpkgs.nixlore.dev> <108990.rc843373814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108990#discussion_r843889592
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/koules/default.nix b/pkgs/games/koules/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  version = "1.4";
> +
> +  src = fetchurl {
> +    url = "https://www.ucw.cz/~hubicka/koules/packages/${pname}${version}-src.tar.gz";
> +    sha256 = "06x2wkpns14kii9fxmxbmj5lma371qj00hgl7fc5kggfmzz96vy3";
> +  };
> +
> +  # Debian maintains lots of patches for koules. Let's include all of them.

Yes, I believe so. Debian does a good job keeping otherwise-unmaintained, but still nice, packages alive!
