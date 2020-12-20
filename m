From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Clean up how linux and gcc config is specified
Date: Sun, 20 Dec 2020 09:55:56 +0000
Message-ID: <107214.rc546352759@nixpkgs.nixlore.dev>
In-Reply-To: <107214.patch.892998961458@nixpkgs.nixlore.dev>
References: <107214@nixpkgs.nixlore.dev> <107214.patch.892998961458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107214#discussion_r546352759
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -61,139 +188,38 @@ rec {
> [...]
> +        # Kdb, for kernel troubles
> +        KGDB y
> +        KGDB_SERIAL_CONSOLE y
> +        KGDB_KDB y
> +      '';
> +      makeFlags = [ "LOADADDR=0x0200000" ];
> +      target = "uImage";
> +      DBT = true; # Beyond 3.10

DTB (multiple occurrences of this typo)
