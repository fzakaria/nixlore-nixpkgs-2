From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Wed, 19 Jul 2023 21:29:58 +0000
Message-ID: <235024.rc1268685314@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1266071285@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1266071285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1268685314
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +      version = "11";
> +      toolkit = cudaPackages_11_8.cudatoolkit;
> +    }
> +    {
> +      version = "12";
> +      toolkit = cudaPackages_12.cudatoolkit;
> +    }
> +  ];

Yes, and this additional complexity will be alleviated shortly with https://github.com/NixOS/nixpkgs/pull/233581
