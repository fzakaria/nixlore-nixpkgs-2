From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.telegraph: init at 2.1.0
Date: Mon, 05 Sep 2022 18:37:50 +0000
Message-ID: <189887.rc963087275@nixpkgs.nixlore.dev>
In-Reply-To: <189887.patch.991d1aa0a80b@nixpkgs.nixlore.dev>
References: <189887@nixpkgs.nixlore.dev> <189887.patch.991d1aa0a80b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189887#discussion_r963087275
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telegraph/default.nix b/pkgs/development/python-modules/telegraph/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildPythonPackage, fetchPypi, pythonOlder, requests }:

Easier to read diff in the future.

```suggestion
{ lib
, buildPythonPackage
, fetchPypi
, pythonOlder
, requests
}:
```
