From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pytest-celery: switch to correct versioned github tarball
Date: Tue, 08 Feb 2022 21:40:26 +0000
Message-ID: <158695.rc802081839@nixpkgs.nixlore.dev>
In-Reply-To: <158695.patch.6b9adcbbe1a5@nixpkgs.nixlore.dev>
References: <158695@nixpkgs.nixlore.dev> <158695.patch.6b9adcbbe1a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158695#discussion_r802081839
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-celery/default.nix b/pkgs/development/python-modules/pytest-celery/default.nix
> @@ -1,21 +1,29 @@
> [...]
> -  doCheck = false; # This package has nothing to test or import.
> +  # This package has nothing to test or import.
> +  doCheck = false;
>  
>    meta = with lib; {
> -    description = "pytest plugin for unittest subTest() support and subtests fixture";
> -    homepage = "https://github.com/pytest-dev/pytest-subtests";
> +    description = "pytest plugin to enable celery.contrib.pytest";

```suggestion
    description = "Pytest plugin to enable celery.contrib.pytest";
```
