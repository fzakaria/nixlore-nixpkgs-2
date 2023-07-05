From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Wed, 05 Jul 2023 23:45:40 +0000
Message-ID: <228288.rc1253760288@nixpkgs.nixlore.dev>
In-Reply-To: <228288.patch.c92947c26676@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.patch.c92947c26676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1253760288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bcf/default.nix b/pkgs/development/python-modules/bcf/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "i28VewTB2XEZSfk0UeCuwB7Z2wz4qPBhzvxJIYkKwJ4=";
> +  };
> +
> +  postPatch = ''
> +    sed -ri 's/@@VERSION@@/${version}/g' \
> +      bcf/__init__.py setup.py
> +  '';

same here
