From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mariadb: 10.4.15 -> 10.5.8
Date: Fri, 20 Nov 2020 14:00:40 +0000
Message-ID: <91944.rc527708903@nixpkgs.nixlore.dev>
In-Reply-To: <91944.rc527193570@nixpkgs.nixlore.dev>
References: <91944@nixpkgs.nixlore.dev> <91944.rc527193570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91944#discussion_r527708903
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

Source? [This](https://mariadb.com/docs/features/whats-new/whats-new-in-community-server-105/#tokudb-storage-engine) just says they're not including it in packages anymore? Does that equal dropping support in MariaDB-speak?
