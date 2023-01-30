From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etebase-server: 0.10.0 -> 0.11.0
Date: Mon, 30 Jan 2023 17:14:04 +0000
Message-ID: <208927.rc1090915516@nixpkgs.nixlore.dev>
In-Reply-To: <208927.patch.81af5f82eb56@nixpkgs.nixlore.dev>
References: <208927@nixpkgs.nixlore.dev> <208927.patch.81af5f82eb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208927#discussion_r1090915516
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
> @@ -25,8 +36,11 @@ buildPythonPackage rec {
>      pynacl
>      redis
>      typing-extensions
> -  ] ++ lib.optional withLdap python-ldap
> -    ++ lib.optional withPostgres psycopg2;
> +  ] ++ lib.optional withLdap [

It results in nested lists.
