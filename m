From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parquet-tools: init at 0.2.9
Date: Sun, 31 Oct 2021 11:11:40 +0000
Message-ID: <142562.rc739794609@nixpkgs.nixlore.dev>
In-Reply-To: <142562.rc734464340@nixpkgs.nixlore.dev>
References: <142562@nixpkgs.nixlore.dev> <142562.rc734464340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142562#discussion_r739794609
X-GitHub-Login: cpcloud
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

Ok, we can update this package once that PR lands. In the meantime, can we merge this PR?
