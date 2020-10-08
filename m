From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.qiskit: 0.20.0 -> 0.23.1, update dependencies & subpackages
Date: Thu, 08 Oct 2020 12:51:48 +0000
Message-ID: <100007.rc501694769@nixpkgs.nixlore.dev>
In-Reply-To: <100007.rc501480322@nixpkgs.nixlore.dev>
References: <100007@nixpkgs.nixlore.dev> <100007.rc501480322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100007#discussion_r501694769
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix b/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
> @@ -44,31 +56,16 @@ buildPythonPackage rec {
> [...]
>      pytestCheckHook
> +    nbconvert
> +    nbformat
>      pproxy
>      vcrpy
> -  ];
> -  dontUseSetuptoolsCheck = true;
> +  ] ++ visualizationPackages;

Ok, I assumed there was some sort of unique filter when adding packages, but I have no objection.
