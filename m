From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.apache-airflow: 1.10.5 -> 1.10.14
Date: Mon, 18 Jan 2021 11:28:44 +0000
Message-ID: <106696.rc559499850@nixpkgs.nixlore.dev>
In-Reply-To: <106696.patch.1ae6d3296bc9@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev> <106696.patch.1ae6d3296bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696#discussion_r559499850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix b/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  checkInputs = [ pytestCheckHook psycopg2 pymysql ];
> +
> +  meta = with lib; {
> +    description = "SQLALchemy JSONField implementation for storing dicts as SQL";
> +    homepage = "https://github.com/penguinolog/sqlalchemy_jsonfield";
> +    changelog = "https://github.com/penguinolog/sqlalchemy_jsonfield/blob/master/CHANGELOG.rst";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ];

same
