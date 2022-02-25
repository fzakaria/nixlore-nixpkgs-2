From: "maxwindiff" <maxwindiff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: fix invalid PLUGIN_AUTH_PAM value
Date: Fri, 25 Feb 2022 03:18:28 +0000
Message-ID: <145159.c1050480997@nixpkgs.nixlore.dev>
In-Reply-To: <145159@nixpkgs.nixlore.dev>
References: <145159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145159#issuecomment-1050480997
X-GitHub-Login: maxwindiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @aanderse, rebased and squashed.

Built again and seems to work (and now on 10.6.7):

```
 19:10:54 nixpkgs (fix-mariadb-auth-pam-flag) % nix shell mariadb.server -f $PWD 
 19:16:38 nixpkgs (fix-mariadb-auth-pam-flag) % mariadbd --help
mariadbd  Ver 10.6.7-MariaDB for osx10.17 on arm64 (MariaDB Server)
Copyright (c) 2000, 2018, Oracle, MariaDB Corporation Ab and others.

Starts the MariaDB database server.

Usage: mariadbd [OPTIONS]

For more help options (several pages), use mysqld --verbose --help.
```
