From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pgaudit: init at 1.7.0
Date: Fri, 20 Jan 2023 14:12:06 +0000
Message-ID: <208250.rc1082589264@nixpkgs.nixlore.dev>
In-Reply-To: <208250.patch.1aaf43022fc0@nixpkgs.nixlore.dev>
References: <208250@nixpkgs.nixlore.dev> <208250.patch.1aaf43022fc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208250#discussion_r1082589264
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgaudit.nix b/pkgs/servers/sql/postgresql/ext/pgaudit.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchFromGitHub, kerberos, openssl, postgresql }:

```suggestion
{ lib, stdenv, fetchFromGitHub, libkrb5, openssl, postgresql }:
```
`kerberos` is an alias, so this won't evaluate without them
