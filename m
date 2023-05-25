From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Thu, 25 May 2023 19:18:42 +0000
Message-ID: <228288.rc1205918890@nixpkgs.nixlore.dev>
In-Reply-To: <228288.patch.c92947c26676@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.patch.c92947c26676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1205918890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bcf/default.nix b/pkgs/development/python-modules/bcf/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    sha256 = "i28VewTB2XEZSfk0UeCuwB7Z2wz4qPBhzvxJIYkKwJ4=";
> +  };
> +
> +  postPatch = ''
> +    sed -ri 's/@@VERSION@@/${version}/g' \
> +      bcf/__init__.py setup.py
> +  '';
> +  doCheck = false;

This needs a comment
