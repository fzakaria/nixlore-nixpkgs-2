From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kea: 1.5.0-P1 -> 1.8.2
Date: Mon, 11 Jan 2021 18:09:42 +0000
Message-ID: <107759.rc555242934@nixpkgs.nixlore.dev>
In-Reply-To: <107759.patch.f07cef2e7fff@nixpkgs.nixlore.dev>
References: <107759@nixpkgs.nixlore.dev> <107759.patch.f07cef2e7fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107759#discussion_r555242934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/kea/default.nix b/pkgs/tools/networking/kea/default.nix
> @@ -20,15 +27,20 @@ stdenv.mkDerivation rec {
> [...]
> +    "--enable-shell"
>      "--localstatedir=/var"
> -    "--with-pgsql=${postgresql}/bin/pg_config"
>      "--with-mysql=${lib.getDev libmysqlclient}/bin/mysql_config"
> +    "--with-pgsql=${postgresql}/bin/pg_config"
>    ];
>  
>    nativeBuildInputs = [ autoreconfHook pkgconfig ];

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config ];
```
