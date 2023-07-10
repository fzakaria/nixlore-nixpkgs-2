From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypika: init at 0.48.9
Date: Mon, 10 Jul 2023 11:21:08 +0000
Message-ID: <242556.rc1258101206@nixpkgs.nixlore.dev>
In-Reply-To: <242556.rc1257928853@nixpkgs.nixlore.dev>
References: <242556@nixpkgs.nixlore.dev> <242556.rc1257928853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242556#discussion_r1258101206
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypika/default.nix b/pkgs/development/python-modules/pypika/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    parameterized
> +    unittestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "PyPika is a python SQL query builder that exposes the full richness of the SQL language using a syntax that reflects the resulting query. PyPika excels at all sorts of SQL queries but is especially useful for data analysis";

Oh yeah. They had fit a lot in that tiny repo description bix. :-)
