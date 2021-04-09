From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse-cli: init at 0.3.7
Date: Fri, 09 Apr 2021 00:00:28 +0000
Message-ID: <118862.rc610214884@nixpkgs.nixlore.dev>
In-Reply-To: <118862.patch.300c240afaf3@nixpkgs.nixlore.dev>
References: <118862@nixpkgs.nixlore.dev> <118862.patch.300c240afaf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118862#discussion_r610214884
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickhouse-cli/default.nix b/pkgs/development/python-modules/clickhouse-cli/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    click
> +    prompt_toolkit
> +    pygments
> +    requests
> +    sqlparse
> +  ];

checkPhase and pythonImportsCheck missing.
