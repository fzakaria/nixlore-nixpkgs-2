From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psycopg: package pool and c variants
Date: Sun, 14 Aug 2022 17:10:17 +0000
Message-ID: <186632.rc945318809@nixpkgs.nixlore.dev>
In-Reply-To: <186632.rc945314174@nixpkgs.nixlore.dev>
References: <186632@nixpkgs.nixlore.dev> <186632.rc945314174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186632#discussion_r945318809
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg/pool.nix b/pkgs/development/python-modules/psycopg/pool.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  sourceRoot = "source/psycopg_pool";
> +
> +  propagatedBuildInputs = lib.optionals (pythonOlder "3.10") [
> +    typing-extensions
> +  ];
> +
> +  doCheck = false;

Might be worth including a comment to this effect. (oh heh)
