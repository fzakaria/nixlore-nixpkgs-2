From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: python3Packages.scipy: allow overriding BLAS
Date: Fri, 05 May 2023 15:28:16 +0000
Message-ID: <230131.rc1186230835@nixpkgs.nixlore.dev>
In-Reply-To: <230131.patch.28355c2c6fed@nixpkgs.nixlore.dev>
References: <230131@nixpkgs.nixlore.dev> <230131.patch.28355c2c6fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230131#discussion_r1186230835
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -82,7 +90,17 @@ buildPythonPackage rec {
>      blas = numpy.blas;
>    };
>  
> -  setupPyBuildFlags = [ "--fcompiler='gnu95'" ];

@FRidh Git says you authored this. AFAIU this was a no-op since `format = "pyproject"`, and it would have been a no-op now with `format = "build"`. I do not know what this option was originally introduced for and whether I should restore it
