From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create services.mlflow
Date: Thu, 01 Sep 2022 00:45:54 +0000
Message-ID: <181484.rc960129495@nixpkgs.nixlore.dev>
In-Reply-To: <181484.rc954952277@nixpkgs.nixlore.dev>
References: <181484@nixpkgs.nixlore.dev> <181484.rc954952277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181484#discussion_r960129495
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/mlflow/default.nix b/nixos/modules/services/development/mlflow/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +          default = "sqlite:////var/lib/mlflow/mlruns.db";
> +          description = ''
> +            URI to which to persist experiment and run data.
> +
> +            Acceptable URIs are SQLAlchemy-compatible database connection
> +            strings (e.g. 'sqlite:///path/to/file.db') or local filesystem URIs
> +            (e.g. 'file:///absolute/path/to/directory'). Using a SQL-backed
> +            store is required for a number of features.

I think it would be great to have a `postgresql:///mlflow` example for people who run in trust setups with a `mlflow` database.
