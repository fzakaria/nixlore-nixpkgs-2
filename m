From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware/intel: add opencl option
Date: Sat, 15 Jun 2024 13:13:03 +0000
Message-ID: <219657.rc1641156753@nixpkgs.nixlore.dev>
In-Reply-To: <219657.patch.23c6b4eaaeeb@nixpkgs.nixlore.dev>
References: <219657@nixpkgs.nixlore.dev> <219657.patch.23c6b4eaaeeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219657#discussion_r1641156753
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/intel-opencl.nix b/nixos/modules/hardware/cpu/intel-opencl.nix
> @@ -0,0 +1,31 @@
> [...]
> +        "intel-compute-runtime"
> +        "intel-ocl"
> +        "beignet"
> +      ]
> +    );
> +    default = null;
> +    description = ''
> +      Select the Intel OpenCL runtime to use. Choose your runtime based on your Intel CPU/GPU generation.

I consider this option documentation, also it's the same amount of code to add stuff to extraPackages, this one makes it easier to discover what needs to be done to get opencl running on a given Intel CPU.
