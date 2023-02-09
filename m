From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgadmin4-desktopmode: init at 6.19, pgadmin4: simplify tests
Date: Thu, 09 Feb 2023 07:11:19 +0000
Message-ID: <215110.rc1101056111@nixpkgs.nixlore.dev>
In-Reply-To: <215110.rc1101053051@nixpkgs.nixlore.dev>
References: <215110@nixpkgs.nixlore.dev> <215110.rc1101053051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215110#discussion_r1101056111
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -200,23 +160,112 @@ pythonPackages.buildPythonApplication rec {
> [...]
> +    postgresqlTestHook
> +    postgresql
> +    pythonPackages.testscenarios
> +    pythonPackages.selenium
> +  ];
> +
> +  checkPhase =
> +    ''

yeah, fixed that
