From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgbackrest: init at 2.41
Date: Fri, 21 Oct 2022 17:56:08 +0000
Message-ID: <183465.rc1002051304@nixpkgs.nixlore.dev>
In-Reply-To: <183465.patch.d72eb969b070@nixpkgs.nixlore.dev>
References: <183465@nixpkgs.nixlore.dev> <183465.patch.d72eb969b070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183465#discussion_r1002051304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/pgbackrest/default.nix b/pkgs/tools/backup/pgbackrest/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  openssl,
> +  lz4,
> +  bzip2,
> +  libxml2,
> +  zlib,
> +  zstd,
> +  libyaml,
> +}:

Using alejandra is not allowed in nixpkgs.
