From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update JAX
Date: Thu, 15 Jun 2023 12:21:34 +0000
Message-ID: <227145.rc1230926892@nixpkgs.nixlore.dev>
In-Reply-To: <227145.rc1229551894@nixpkgs.nixlore.dev>
References: <227145@nixpkgs.nixlore.dev> <227145.rc1229551894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227145#discussion_r1230926892
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/prefetch.sh b/pkgs/development/python-modules/jaxlib/prefetch.sh
> @@ -1,7 +1,46 @@
> [...]
> +
> +  echo "    $key = {" >> $hashfile
> +  echo "      name = \"$name\";" >> $hashfile
> +  echo "      url = \"$url\";" >> $hashfile
> +  echo "      hash = \"$hash\";" >> $hashfile
> +  echo "    };" >> $hashfile
> +
> +  echo

As CPU wheels are now fetched from Pypi, I adopted the approach of @samuela for this.
