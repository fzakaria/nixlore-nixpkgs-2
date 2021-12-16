From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dataset: init at 1.5.2
Date: Thu, 16 Dec 2021 11:44:36 +0000
Message-ID: <125144.rc770465394@nixpkgs.nixlore.dev>
In-Reply-To: <125144.patch.c125daf8a21f@nixpkgs.nixlore.dev>
References: <125144@nixpkgs.nixlore.dev> <125144.patch.c125daf8a21f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125144#discussion_r770465394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataset/default.nix b/pkgs/development/python-modules/dataset/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    sqlalchemy alembic banal
> +  ];
> +
> +  # checks attempt to import nonexistent module 'test.test' and fail
> +  doCheck = false;

Please add a pythonImportsCheck.
