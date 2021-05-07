From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.25.0 -> 0.26.2
Date: Fri, 07 May 2021 20:21:34 +0000
Message-ID: <121606.rc628490635@nixpkgs.nixlore.dev>
In-Reply-To: <121606.patch.2d90781e4d78@nixpkgs.nixlore.dev>
References: <121606@nixpkgs.nixlore.dev> <121606.patch.2d90781e4d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121606#discussion_r628490635
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
> @@ -61,16 +74,10 @@ buildPythonPackage rec {
> [...]
> -    substituteInPlace setup.py --replace "'cmake!=3.17,!=3.17.0'," ""
> -  '';
> -
>    # Disable using conan for build
>    preBuild = ''
>      export DISABLE_CONAN=1
>    '';
> -

Why delete random stuff?
