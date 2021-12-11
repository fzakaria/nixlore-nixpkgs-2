From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mariadb: init at 1.0.9
Date: Sat, 11 Dec 2021 08:53:17 +0000
Message-ID: <150004.rc767131291@nixpkgs.nixlore.dev>
In-Reply-To: <150004.patch.e15100a2265b@nixpkgs.nixlore.dev>
References: <150004@nixpkgs.nixlore.dev> <150004.patch.e15100a2265b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150004#discussion_r767131291
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mariadb/default.nix b/pkgs/development/python-modules/mariadb/default.nix
> @@ -0,0 +1,22 @@
> +{ buildPythonPackage, fetchPypi, libmysqlclient, lib }:

```suggestion
{ buildPythonPackage, fetchPypi, libmysqlclient, lib }:

```
