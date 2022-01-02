From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/remove-old-aliases.py: script to remove aliases older than $date
Date: Sun, 02 Jan 2022 18:00:21 +0000
Message-ID: <152162.rc777238303@nixpkgs.nixlore.dev>
In-Reply-To: <152162.patch.0db4ecb8aff2@nixpkgs.nixlore.dev>
References: <152162@nixpkgs.nixlore.dev> <152162.patch.0db4ecb8aff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152162#discussion_r777238303
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/remove-old-aliases.py b/maintainers/scripts/remove-old-aliases.py
> @@ -0,0 +1,83 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i python3 -p "python3.withPackages(ps: with ps; [ dateutil ])"
> +# example usage:
> +# $ NIX_PATH=nixpkgs=$PWD ./maintainers/scripts/remove-old-aliases.py --year 2018 --file ./pkgs/top-level/aliases.nix --dry-run
> +# Also check this file with mypy after every change!

I removed all globals and added some docs.
