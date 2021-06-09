From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow-lite: init at 2.5.0
Date: Wed, 09 Jun 2021 13:39:31 +0000
Message-ID: <96001.rc648311736@nixpkgs.nixlore.dev>
In-Reply-To: <96001.rc648303799@nixpkgs.nixlore.dev>
References: <96001@nixpkgs.nixlore.dev> <96001.rc648303799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96001#discussion_r648311736
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorflow-lite/default.nix b/pkgs/development/libraries/science/math/tensorflow-lite/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    owner = "google";
> +    repo = "farmhash";
> +    rev = "816a4ae622e964763ca0862d9dbd19324a1eaf45";
> +    sha256 = "1mqxsljq476n1hb8ilkrpb39yz3ip2hnc7rhzszz4sri8ma7qzp6";
> +  };
> +
> +  fft2d-src = fetchurl {
> +    url = "http://www.kurims.kyoto-u.ac.jp/~ooura/fft2d.tgz";

It doesn't really change over time AFAICT. It looks like it's been at that address for a very long time.
