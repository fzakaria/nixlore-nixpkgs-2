From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.peewee: 3.14.4 -> 3.14.8
Date: Wed, 10 Nov 2021 08:57:33 +0000
Message-ID: <145179.rc746369935@nixpkgs.nixlore.dev>
In-Reply-To: <145179.rc745477679@nixpkgs.nixlore.dev>
References: <145179@nixpkgs.nixlore.dev> <145179.rc745477679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145179#discussion_r746369935
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/peewee/default.nix b/pkgs/development/python-modules/peewee/default.nix
> @@ -1,50 +1,58 @@
> [...]
> -    cython # compile speedups
> +    cython
>    ];
>  
>    propagatedBuildInputs = [
> -    apsw # sqlite performance improvement
> +    apsw
>    ] ++ (lib.optional withPostgres psycopg2)

Thanks
