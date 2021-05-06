From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pwntools: add bash completions
Date: Thu, 06 May 2021 17:02:03 +0000
Message-ID: <121907.rc627610669@nixpkgs.nixlore.dev>
In-Reply-To: <121907.patch.65a5b34b5825@nixpkgs.nixlore.dev>
References: <121907@nixpkgs.nixlore.dev> <121907.patch.65a5b34b5825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121907#discussion_r627610669
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
> @@ -58,7 +53,19 @@ buildPythonPackage rec {
>      intervaltree
>    ];
>  
> -  doCheck = false; # no setuptools tests for the package
> +  # There are no setuptools tests
> +  doCheck = false;

No need to reformulate random stuff. Let's keep the diff small.
