From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etebase-server: add option withPostgres
Date: Thu, 03 Nov 2022 13:39:51 +0000
Message-ID: <196342.rc1012913793@nixpkgs.nixlore.dev>
In-Reply-To: <196342.patch.bdb03bc365e6@nixpkgs.nixlore.dev>
References: <196342@nixpkgs.nixlore.dev> <196342.patch.bdb03bc365e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196342#discussion_r1012913793
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
> @@ -24,7 +25,8 @@ buildPythonPackage rec {
>      pynacl
>      redis
>      typing-extensions
> -  ] ++ lib.optional withLdap python-ldap;
> +  ] ++ lib.optional withLdap python-ldap
> +  ++ lib.optional withPostgres psycopg2;

```suggestion
    ++ lib.optional withPostgres psycopg2;
```

Usually the indentation is so the operators align.
