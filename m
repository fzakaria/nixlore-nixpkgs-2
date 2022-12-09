From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Fri, 09 Dec 2022 03:05:00 +0000
Message-ID: <174634.rc1044050703@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#discussion_r1044050703
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules-new/packages.nix b/pkgs/development/lisp-modules-new/packages.nix
> @@ -341,96 +333,4 @@ let
> [...]
> -    nativeBuildInputs = [ pkgs.gfortran ];
> -    nativeLibs = [ pkgs.openblas ];
> -    patches = [ ./patches/magicl-dont-build-fortran-twice.patch ];
> -  };
> -
> -  };
> -
>  in packages

Missed a line here
