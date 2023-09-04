From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psycopg2cffi: run tests
Date: Mon, 04 Sep 2023 08:39:12 +0000
Message-ID: <253151.rc1314618958@nixpkgs.nixlore.dev>
In-Reply-To: <253151.patch.fed795df7613@nixpkgs.nixlore.dev>
References: <253151@nixpkgs.nixlore.dev> <253151.patch.fed795df7613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253151#discussion_r1314618958
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg2cffi/default.nix b/pkgs/development/python-modules/psycopg2cffi/default.nix
> @@ -1,4 +1,4 @@
> -{ buildPythonPackage, cffi, fetchFromGitHub, lib, postgresql, pytestCheckHook, six }:
> +{ buildPythonPackage, cffi, fetchFromGitHub, lib, postgresql, postgresqlTestHook, pytestCheckHook, six }:

```suggestion
{ buildPythonPackage
, cffi
, fetchFromGitHub
, lib
, postgresql
, postgresqlTestHook
, pytestCheckHook
, six 
}:
```
