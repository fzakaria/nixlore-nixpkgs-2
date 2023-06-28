From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pgvector: init at 0.1.8
Date: Wed, 28 Jun 2023 15:55:23 +0000
Message-ID: <240361.rc1245439505@nixpkgs.nixlore.dev>
In-Reply-To: <240361.patch.4733e42a5a64@nixpkgs.nixlore.dev>
References: <240361@nixpkgs.nixlore.dev> <240361.patch.4733e42a5a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240361#discussion_r1245439505
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgvector/default.nix b/pkgs/development/python-modules/pgvector/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    numpy
> +  ];
> +
> +  # tests require db access
> +  doCheck = false;

We have `postgresqlTestHook` to set up a postgresql database during tests.
