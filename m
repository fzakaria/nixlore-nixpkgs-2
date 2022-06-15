From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytorch: add pybind11 to buildInputs
Date: Wed, 15 Jun 2022 22:27:14 +0000
Message-ID: <175962.rc898489921@nixpkgs.nixlore.dev>
In-Reply-To: <175962.patch.b49632754b64@nixpkgs.nixlore.dev>
References: <175962@nixpkgs.nixlore.dev> <175962.patch.b49632754b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175962#discussion_r898489921
X-GitHub-Login: samuela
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

I'm assuming this proved necessary in order to get the build to go through? I guess it was relying on PyTorch's pybind11 headers previously?
