From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.checksumdir: init at 1.2.0
Date: Thu, 21 Sep 2023 03:45:47 +0000
Message-ID: <255497.rc1332405904@nixpkgs.nixlore.dev>
In-Reply-To: <255497.patch.df76aa755138@nixpkgs.nixlore.dev>
References: <255497@nixpkgs.nixlore.dev> <255497.patch.df76aa755138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255497#discussion_r1332405904
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/checksumdir/default.nix b/pkgs/development/python-modules/checksumdir/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, wheel
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "checksumdir";
> +  version = "1.2.0";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
This is a fairly new parameter, but will become mainstream in the future.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
