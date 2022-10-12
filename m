From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nvidia-ml-py: init 11.515.48
Date: Wed, 12 Oct 2022 08:43:01 +0000
Message-ID: <189028.rc993165969@nixpkgs.nixlore.dev>
In-Reply-To: <189028.rc993161520@nixpkgs.nixlore.dev>
References: <189028@nixpkgs.nixlore.dev> <189028.rc993161520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189028#discussion_r993165969
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nvidia-ml-py/default.nix b/pkgs/development/python-modules/nvidia-ml-py/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    ./0001-locate-libnvidia-ml.so.1-on-NixOS.patch
> +  ];
> +
> +  meta = {
> +    description = "Python Bindings for the NVIDIA Management Library";
> +    homepage = "https://pypi.org/project/nvidia-ml-py";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ GaetanLepage ];

Done :)
