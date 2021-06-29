From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Tue, 29 Jun 2021 21:53:49 +0000
Message-ID: <128632.rc660989857@nixpkgs.nixlore.dev>
In-Reply-To: <128632.patch.f41d6886eea4@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev> <128632.patch.f41d6886eea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632#discussion_r660989857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix b/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/penguinolog/sqlalchemy_jsonfield";
> +    description = "SQLALchemy JSONField implementation for storing dicts at SQL independently from JSON type support";
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.ivan-tkatchev ];
> +  };
> +}
> +

One final new line to much.
