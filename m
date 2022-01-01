From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ormar: init at 0.10.23
Date: Sat, 01 Jan 2022 11:47:38 +0000
Message-ID: <152630.rc777103954@nixpkgs.nixlore.dev>
In-Reply-To: <152630.rc776525059@nixpkgs.nixlore.dev>
References: <152630@nixpkgs.nixlore.dev> <152630.rc776525059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152630#discussion_r777103954
X-GitHub-Login: fabaff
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

No need for patching. `pytest-cov` and `codecov` can simply be removed.
