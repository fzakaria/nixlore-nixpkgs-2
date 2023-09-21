From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2023-09-15 (python3: 3.10 -> 3.11)
Date: Thu, 21 Sep 2023 11:32:50 +0000
Message-ID: <251878.rc1332911668@nixpkgs.nixlore.dev>
In-Reply-To: <251878@nixpkgs.nixlore.dev>
References: <251878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251878#discussion_r1332911668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrevolve/default.nix b/pkgs/development/python-modules/pyrevolve/default.nix
> @@ -24,21 +26,23 @@ buildPythonPackage rec {
>    };
>  
>    nativeBuildInputs = [
> -    versioneer
>      cython
> +    flake8

That is a linter which we don't want to run
