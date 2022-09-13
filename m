From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-sql-cli: init at 0.1.4
Date: Tue, 13 Sep 2022 09:05:43 +0000
Message-ID: <189855.rc969351889@nixpkgs.nixlore.dev>
In-Reply-To: <189855.patch.d240bf08af8c@nixpkgs.nixlore.dev>
References: <189855@nixpkgs.nixlore.dev> <189855.patch.d240bf08af8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189855#discussion_r969351889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/databricks-sql-connector/default.nix b/pkgs/development/python-modules/databricks-sql-connector/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    thrift pandas pyarrow
> +  ];
> +
> +  checkInputs = [
> +    pytest
> +  ];
> +
> +  checkPhase = "pytest tests/unit";  # Other tests require Databricks account

Please use pytestCheckHook
