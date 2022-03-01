From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.11] python3Packages.b2sdk: 1.13.0 -> 1.14.1
Date: Tue, 01 Mar 2022 16:34:02 +0000
Message-ID: <162267.rc816940812@nixpkgs.nixlore.dev>
In-Reply-To: <162267.patch.b18a9124e640@nixpkgs.nixlore.dev>
References: <162267@nixpkgs.nixlore.dev> <162267.patch.b18a9124e640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162267#discussion_r816940812
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/b2sdk/default.nix b/pkgs/development/python-modules/b2sdk/default.nix
> @@ -47,7 +48,8 @@ buildPythonPackage rec {
>      substituteInPlace setup.py \
>        --replace 'setuptools_scm<6.0' 'setuptools_scm'
>      substituteInPlace requirements.txt \
> -      --replace 'arrow>=0.8.0,<1.0.0' 'arrow'
> +      --replace 'arrow>=0.8.0,<1.0.0' 'arrow' \

we should probably remove the no-longer-relevant entry
```suggestion
```
