From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyialarm: init at 1.5
Date: Wed, 05 May 2021 21:04:45 +0000
Message-ID: <121837.rc626896338@nixpkgs.nixlore.dev>
In-Reply-To: <121837.patch.7e7c78886ef1@nixpkgs.nixlore.dev>
References: <121837@nixpkgs.nixlore.dev> <121837.patch.7e7c78886ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121837#discussion_r626896338
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyialarm/default.nix b/pkgs/development/python-modules/pyialarm/default.nix
> @@ -0,0 +1,37 @@
> +{ lib
> +, buildPythonPackage
> +, dicttoxml
> +, fetchFromGitHub
> +, pythonOlder
> +, xmltodict

Sorting
```suggestion
{ lib
, buildPythonPackage
, pythonOlder
, fetchFromGitHub
, dicttoxml
, xmltodict
```
