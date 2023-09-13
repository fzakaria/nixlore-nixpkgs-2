From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mypy-boto3-cognito-idp: init at 1.28.36
Date: Wed, 13 Sep 2023 16:40:12 +0000
Message-ID: <253315.rc1324790062@nixpkgs.nixlore.dev>
In-Reply-To: <253315.patch.bec2e724cd2d@nixpkgs.nixlore.dev>
References: <253315@nixpkgs.nixlore.dev> <253315.patch.bec2e724cd2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253315#discussion_r1324790062
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
> @@ -0,0 +1,52 @@
> +{ lib
> +, boto3
> +, stdenv
> +, buildPythonPackage
> +, mypy-boto3-builder

```suggestion
```

Looks like `mypy-boto3-builder` is now unused
