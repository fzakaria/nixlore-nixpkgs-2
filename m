From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coinmetrics-api-client: init at 2022.8.29.6
Date: Wed, 24 Aug 2022 21:40:17 +0000
Message-ID: <187521.rc954323325@nixpkgs.nixlore.dev>
In-Reply-To: <187521.patch.ef49a84500e0@nixpkgs.nixlore.dev>
References: <187521@nixpkgs.nixlore.dev> <187521.patch.ef49a84500e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187521#discussion_r954323325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coinmetrics-api-client/default.nix b/pkgs/development/python-modules/coinmetrics-api-client/default.nix
> @@ -0,0 +1,42 @@
> +{ buildPythonPackage, fetchPypi, lib, orjson, pandas, poetry-core
> +, pytestCheckHook, pytest-mock, pythonOlder, python-dateutil, requests, typer
> +, websocket-client, fetchFromGitHub }:

```suggestion
, websocket-client }:
```
Unused inputs should be removed. I did not double check if there are any other unused ones.
