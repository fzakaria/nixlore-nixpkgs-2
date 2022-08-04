From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Thu, 04 Aug 2022 09:08:47 +0000
Message-ID: <183099.rc937540586@nixpkgs.nixlore.dev>
In-Reply-To: <183099.rc937157352@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.rc937157352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r937540586
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +    substituteInPlace requirements.txt \
> +        --replace "cmsis-pack-manager<0.3.0" "cmsis-pack-manager" \
> +        --replace "cryptography>=3.4.4,<37" "cryptography" \
> +        --replace "deepmerge==0.3.0" "deepmerge" \
> +        --replace "jinja2>=2.11,<3.1" "jinja2" \
> +        --replace "pylink-square>=0.8.2,<0.11.9" "pylink-square" \
> +        --replace "pyocd-pemicro>=1.1.1,<1.2.0" "" \
> +        --replace "pyocd>=0.28.3,<=0.31.0" "pyocd"

Yes, I implemented it using that.
