From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psycopg: package pool and c variants
Date: Sun, 14 Aug 2022 17:13:34 +0000
Message-ID: <186632.rc945319172@nixpkgs.nixlore.dev>
In-Reply-To: <186632@nixpkgs.nixlore.dev>
References: <186632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186632#discussion_r945319172
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg/pool.nix b/pkgs/development/python-modules/psycopg/pool.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Connection Pool for Psycopg";
> +    homepage = "https://github.com/psycopg/psycopg/tree/master/psycopg_pool";
> +    license = licenses.lgpl3Plus;
> +    maintaienrs = with maintainers; [ hexa ];

Typo again.
