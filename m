From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Thu, 08 Jul 2021 22:55:31 +0000
Message-ID: <128632.rc666566730@nixpkgs.nixlore.dev>
In-Reply-To: <128632.patch.d7b66a7a010e@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev> <128632.patch.d7b66a7a010e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632#discussion_r666566730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -1,165 +1,206 @@
> [...]
> +
> +in
> +buildPythonPackage rec {
> +  pname = "apache-airflow";
> +  inherit version;
> +  src = airflow-src;
> +
> +  # Airflow depends on the cattrs package; "cattrs >= 1.1.0 dropped support for Python 3.6"

This should be moved to the cattrs package.
