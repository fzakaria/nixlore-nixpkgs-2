From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorch: add pybind11 to buildInputs
Date: Thu, 16 Jun 2022 16:30:20 +0000
Message-ID: <175962.rc899288210@nixpkgs.nixlore.dev>
In-Reply-To: <175962.rc898489921@nixpkgs.nixlore.dev>
References: <175962@nixpkgs.nixlore.dev> <175962.rc898489921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175962#discussion_r899288210
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/functorch/default.nix b/pkgs/development/python-modules/functorch/default.nix
> @@ -29,6 +30,10 @@ buildPythonPackage rec {
>      which
>    ];
>  
> +  buildInputs = [
> +    pybind11
> +  ];

correct, it was able to find pybind headers through pytorch

This seems to be the only package which had this behavior
