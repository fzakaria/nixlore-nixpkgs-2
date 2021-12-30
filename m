From: "felix-andreas" <felix-andreas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ormar: init at 0.10.23
Date: Thu, 30 Dec 2021 10:19:05 +0000
Message-ID: <152630.rc776661597@nixpkgs.nixlore.dev>
In-Reply-To: <152630.rc776525059@nixpkgs.nixlore.dev>
References: <152630@nixpkgs.nixlore.dev> <152630.rc776525059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152630#discussion_r776661597
X-GitHub-Login: felix-andreas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ormar/default.nix b/pkgs/development/python-modules/ormar/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +    psycopg2
> +    mysqlclient
> +    pymysql
> +
> +    pytestCheckHook
> +    pytest-asyncio
> +    pytest-cov

Thanks for the fast feedback! What do you exactly mean by patch out? Remove it from the `pyproject.toml`? Do have a link to an exemplary python package where you apply such a patch?
