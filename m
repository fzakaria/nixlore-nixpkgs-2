From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Fri, 29 Jul 2022 12:53:23 +0000
Message-ID: <183099.rc933226708@nixpkgs.nixlore.dev>
In-Reply-To: <183099.patch.f06e9ce0364f@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.patch.f06e9ce0364f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r933226708
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +        --replace "cmsis-pack-manager<0.3.0" "cmsis-pack-manager" \
> +        --replace "cryptography>=3.4.4,<37" "cryptography" \
> +        --replace "deepmerge==0.3.0" "deepmerge" \
> +        --replace "jinja2>=2.11,<3.1" "jinja2" \
> +        --replace "pylink-square>=0.8.2,<0.11.9" "pylink-square" \
> +        --replace "pyocd-pemicro>=1.1.1,<1.2.0" "" \
> +        --replace "pyocd>=0.28.3,<=0.31.0" "pyocd" \
> +        --replace "pypemicro>=0.1.9,<0.2.0" ""

Consider packaging this dependency or writing up a comment on why is it disabled
