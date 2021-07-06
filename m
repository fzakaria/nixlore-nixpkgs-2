From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Tue, 06 Jul 2021 15:19:41 +0000
Message-ID: <128632.rc664653373@nixpkgs.nixlore.dev>
In-Reply-To: <128632.patch.f41d6886eea4@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev> <128632.patch.f41d6886eea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632#discussion_r664653373
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix b/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    inherit version;
> +    sha256 = "12z9mxaphvmsjlxawyxkhxcrc8grhxcrgygsrikkzxgbpljhnvbn";
> +  };
> +
> +  buildInputs = [ setuptools-scm ];
> +  propagatedBuildInputs = [ sqlalchemy setuptools ];
> +
> +  # The package in PyPI includes no testing support; only the development git version can be tested.

Could we fetch the sources from GitHub to have tests?
