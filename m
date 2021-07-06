From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Tue, 06 Jul 2021 15:21:04 +0000
Message-ID: <128632.rc664654631@nixpkgs.nixlore.dev>
In-Reply-To: <128632.patch.a3510b8eb61e@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev> <128632.patch.a3510b8eb61e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632#discussion_r664654631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-appbuilder/upgrade-to-flask_jwt_extended-4.patch b/pkgs/development/python-modules/flask-appbuilder/upgrade-to-flask_jwt_extended-4.patch
> @@ -0,0 +1,64 @@
> [...]
> +         "jsonschema>=3.0.1, <4",
> +         "marshmallow>=3, <4",
> +         "marshmallow-enum>=1.5.1, <2",
> +         "marshmallow-sqlalchemy>=0.22.0, <0.24.0",
> +         "python-dateutil>=2.3, <3",
> +         "prison>=0.1.3, <1.0.0",
> +-        "PyJWT>=1.7.1, <2.0.0",
> ++        "PyJWT>=2.0.1",

Patching this with substituteInPlace makes updates easier and is less likely to create merge conflicts.
