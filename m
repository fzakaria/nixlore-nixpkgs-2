From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.gym: Remove stale substituteInPlace, pythonPackages.*: Disable tests, treewide: update permanent url redirects
Date: Tue, 26 Jan 2021 08:47:37 +0000
Message-ID: <110824.rc564338369@nixpkgs.nixlore.dev>
In-Reply-To: <110824@nixpkgs.nixlore.dev>
References: <110824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110824#discussion_r564338369
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qreactor/default.nix b/pkgs/development/python-modules/qreactor/default.nix
> @@ -24,14 +23,13 @@ buildPythonPackage rec {
> [...]
> -  ];
> -
>    pythonImportsCheck = [
>      "qreactor"
>    ];
>  
> +  # no tests executed
> +  doCheck = false;

Why remove this? While there are no explicit tests, it does test compiling the code works, right?
