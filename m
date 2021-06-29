From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Tue, 29 Jun 2021 21:55:18 +0000
Message-ID: <128632.rc660990555@nixpkgs.nixlore.dev>
In-Reply-To: <128632.patch.f6d7ad53c4e3@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev> <128632.patch.f6d7ad53c4e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632#discussion_r660990555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-nvd3/default.nix b/pkgs/development/python-modules/python-nvd3/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "05bph75x6ss0nbavwylsbam28h4bvh88nfjgmas5bwhfgvs5zmzv";
> +  };
> +
> +  propagatedBuildInputs = [ python-slugify jinja2 setuptools ];
> +
> +  doCheck = false;

Please add a comment why did you disable tests.

pythonImportsCheck missing.
