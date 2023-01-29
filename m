From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.safe-pysha3: init at 1.0.3
Date: Sun, 29 Jan 2023 20:43:48 +0000
Message-ID: <213427.rc1090048662@nixpkgs.nixlore.dev>
In-Reply-To: <213427.patch.7a0b9d667de3@nixpkgs.nixlore.dev>
References: <213427@nixpkgs.nixlore.dev> <213427.patch.7a0b9d667de3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213427#discussion_r1090048662
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/safe-pysha3/default.nix b/pkgs/development/python-modules/safe-pysha3/default.nix
> @@ -0,0 +1,19 @@
> +{ lib, buildPythonPackage, fetchPypi, pythonOlder }:

```suggestion
{ lib
, buildPythonPackage
, fetchPypi
, pythonOlder
, unittestCheckHook
}:
```

One per line and you're going to need `unittestCheckHoo` to run the tests.
