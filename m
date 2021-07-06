From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Tue, 06 Jul 2021 15:20:34 +0000
Message-ID: <128632.rc664654161@nixpkgs.nixlore.dev>
In-Reply-To: <128632.patch.e6a4acc6ad48@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev> <128632.patch.e6a4acc6ad48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632#discussion_r664654161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marshmallow-oneofschema/default.nix b/pkgs/development/python-modules/marshmallow-oneofschema/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "2.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0s0yr7nv06sfgxglghl2vq74g3m49j60k1hi2qzfsv4bj8hvs35k";
> +  };
> +
> +  propagatedBuildInputs = [ marshmallow setuptools ];

checkInputs or pythonImportsCheck?
