From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nvidia-ml-py: init 11.515.48
Date: Wed, 12 Oct 2022 08:38:59 +0000
Message-ID: <189028.rc993161520@nixpkgs.nixlore.dev>
In-Reply-To: <189028.patch.134802862ffa@nixpkgs.nixlore.dev>
References: <189028@nixpkgs.nixlore.dev> <189028.patch.134802862ffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189028#discussion_r993161520
X-GitHub-Login: FRidh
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

might want to set platforms as this package cannot work on darwin. Should probably be x86_64-linux only.
