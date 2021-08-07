From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.envisage: unbreak package by adding setuptools dependency
Date: Sat, 07 Aug 2021 01:49:25 +0000
Message-ID: <132919.rc684567828@nixpkgs.nixlore.dev>
In-Reply-To: <132919.rc684474880@nixpkgs.nixlore.dev>
References: <132919@nixpkgs.nixlore.dev> <132919.rc684474880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132919#discussion_r684567828
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/envisage/default.nix b/pkgs/development/python-modules/envisage/default.nix
> @@ -15,7 +15,7 @@ buildPythonPackage rec {
>      sha256 = "0zrxlq4v3091727vf10ngc8418sp26raxa8q83i4h0sydfkh2dic";
>    };
>  
> -  propagatedBuildInputs = [ traits apptools ];
> +  propagatedBuildInputs = [ traits apptools setuptools ];

you're right, I could have sworn it used to though.... :(
