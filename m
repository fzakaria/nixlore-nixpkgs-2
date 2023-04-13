From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Thu, 13 Apr 2023 08:42:27 +0000
Message-ID: <225904.rc1165203608@nixpkgs.nixlore.dev>
In-Reply-To: <225904.rc1164800254@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev> <225904.rc1164800254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#discussion_r1165203608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xtensor-python/default.nix b/pkgs/development/python-modules/xtensor-python/default.nix
> @@ -10,26 +10,36 @@
> [...]
>    dontUseSetuptoolsBuild = true;
>    dontUsePipInstall = true;
>    dontUseSetuptoolsCheck = true;
>  
> -  nativeCheckInputs = [
> -    gtest
> -  ];
> +  # NOTE: buildPythonPackage resets doCheck and ignores preCheck

I can't find that in code https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L166
