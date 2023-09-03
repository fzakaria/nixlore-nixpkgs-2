From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresql: move include directory to dev output
Date: Sun, 03 Sep 2023 17:03:14 +0000
Message-ID: <253149.rc1314289395@nixpkgs.nixlore.dev>
In-Reply-To: <253149.rc1314286046@nixpkgs.nixlore.dev>
References: <253149@nixpkgs.nixlore.dev> <253149.rc1314286046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253149#discussion_r1314289395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
> @@ -173,7 +176,7 @@ buildPythonPackage rec {
>      pytestCheckHook
>      postgresql
>    ]
> -  ++ lib.optional (stdenv.isLinux) postgresqlTestHook
> +  ++ lib.optional stdenv.isLinux postgresqlTestHook

same thing :)
