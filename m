From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mariadb: 10.4.15 -> 10.5.8
Date: Thu, 19 Nov 2020 20:57:49 +0000
Message-ID: <91944.rc527193570@nixpkgs.nixlore.dev>
In-Reply-To: <91944.patch.d688f790ddce@nixpkgs.nixlore.dev>
References: <91944@nixpkgs.nixlore.dev> <91944.patch.d688f790ddce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91944#discussion_r527193570
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mysql/mysql.nix b/nixos/tests/mysql/mysql.nix
> @@ -185,19 +185,5 @@ import ./../make-test-python.nix ({ pkgs, ...} : {
>      mariadb.succeed(
>          "echo 'use testdb; drop table rocksdb;' | sudo -u testuser mysql -u testuser"
>      )
> -  '' + pkgs.stdenv.lib.optionalString pkgs.stdenv.isx86_64 ''

Why are you dropping this?
