From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pytest-postgresql: init at 5.0.0
Date: Wed, 27 Sep 2023 23:40:36 +0000
Message-ID: <257714.rc1339341927@nixpkgs.nixlore.dev>
In-Reply-To: <257714.rc1339322175@nixpkgs.nixlore.dev>
References: <257714@nixpkgs.nixlore.dev> <257714.rc1339322175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257714#discussion_r1339341927
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-postgresql/default.nix b/pkgs/development/python-modules/pytest-postgresql/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    port-for
> +    psycopg
> +    pytest
> +  ];
> +
> +  nativeCheckInputs = [
> +    postgresql
> +    pytestCheckHook

Unfortunately this didn't help.
