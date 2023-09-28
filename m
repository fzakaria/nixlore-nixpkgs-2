From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pytest-postgresql: init at 5.0.0
Date: Thu, 28 Sep 2023 13:45:35 +0000
Message-ID: <257714.rc1340183015@nixpkgs.nixlore.dev>
In-Reply-To: <257714.rc1339957062@nixpkgs.nixlore.dev>
References: <257714@nixpkgs.nixlore.dev> <257714.rc1339957062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257714#discussion_r1340183015
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-postgresql/default.nix b/pkgs/development/python-modules/pytest-postgresql/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    sed -i 's#/usr/lib/postgresql/.*/bin/pg_ctl#${postgresql}/bin/pg_ctl#' pytest_postgresql/plugin.py
> +  '';
> +
> +  propagatedBuildInputs = [
> +    mirakuru
> +    port-for
> +    psycopg
> +    pytest

Moved, sorry.
