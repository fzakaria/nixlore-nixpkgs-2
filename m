From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psycopg: package pool and c variants
Date: Sun, 14 Aug 2022 17:12:10 +0000
Message-ID: <186632.rc945319027@nixpkgs.nixlore.dev>
In-Reply-To: <186632.rc945312791@nixpkgs.nixlore.dev>
References: <186632@nixpkgs.nixlore.dev> <186632.rc945312791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186632#discussion_r945319027
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg/c.nix b/pkgs/development/python-modules/psycopg/c.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +buildPythonPackage {
> +  pname = "psycopg-c";
> +  inherit (psycopg) version;
> +  format = "pyproject";
> +
> +  inherit (psycopg) src;

Ugh forgot patching happens relative to `sourceRoot`.
