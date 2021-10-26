From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parquet-tools: init at 0.2.9
Date: Tue, 26 Oct 2021 09:43:19 +0000
Message-ID: <142562.rc736348280@nixpkgs.nixlore.dev>
In-Reply-To: <142562.rc734464340@nixpkgs.nixlore.dev>
References: <142562@nixpkgs.nixlore.dev> <142562.rc734464340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142562#discussion_r736348280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parquet-tools/default.nix b/pkgs/development/python-modules/parquet-tools/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'thrift = "^0.13.0"' 'thrift = "*"' \
> +      --replace 'halo = "^0.0.29"' 'halo = "*"'
> +  '';
> +
> +  nativeBuildInputs = [ poetry ];

https://github.com/ktrueda/parquet-tools/pull/21 should fix that
