From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyeconet: init at 0.1.13
Date: Sun, 11 Apr 2021 14:10:44 +0000
Message-ID: <119083.rc611194570@nixpkgs.nixlore.dev>
In-Reply-To: <119083.patch.48d9b4524a17@nixpkgs.nixlore.dev>
References: <119083@nixpkgs.nixlore.dev> <119083.patch.48d9b4524a17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119083#discussion_r611194570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyeconet/default.nix b/pkgs/development/python-modules/pyeconet/default.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, paho-mqtt
> +, buildPythonPackage
> +, fetchPypi
> +, pytestCheckHook
> +, pythonOlder
> +, aiohttp
> +, mock

```suggestion
, aiohttp
```
