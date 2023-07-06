From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/bcg: init module, nixos/mqtt2influxdb: init module
Date: Thu, 06 Jul 2023 06:16:20 +0000
Message-ID: <228288.rc1253983736@nixpkgs.nixlore.dev>
In-Reply-To: <228288.rc1253759874@nixpkgs.nixlore.dev>
References: <228288@nixpkgs.nixlore.dev> <228288.rc1253759874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228288#discussion_r1253983736
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bcg/default.nix b/pkgs/development/python-modules/bcg/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "2Yh5MeIv+BIxjoO9GOPqq7xTAFhyBvnxPy7DeO2FrkI=";
> +  };
> +
> +  postPatch = ''
> +    sed -ri 's/@@VERSION@@/${version}/g' \
> +      bcg/__init__.py setup.py
> +  '';

Ok.
