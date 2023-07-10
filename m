From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypika: init at 0.48.9
Date: Mon, 10 Jul 2023 22:00:28 +0000
Message-ID: <242556.rc1258954698@nixpkgs.nixlore.dev>
In-Reply-To: <242556.rc1257928853@nixpkgs.nixlore.dev>
References: <242556@nixpkgs.nixlore.dev> <242556.rc1257928853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242556#discussion_r1258954698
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

Addressed in this [force push](https://github.com/NixOS/nixpkgs/compare/c0b44c5734333fcbf476e9a54470faa4f61a06a9..f2699a0ae5c757b910409141e4e282f2334be37e).
