From: "ionutnechita" <ionutnechita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_sunlight: init at 6.1.21
Date: Wed, 15 Mar 2023 11:24:05 +0000
Message-ID: <221129.rc1136902686@nixpkgs.nixlore.dev>
In-Reply-To: <221129.rc1136725545@nixpkgs.nixlore.dev>
References: <221129@nixpkgs.nixlore.dev> <221129.rc1136725545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221129#discussion_r1136902686
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/sunlight-kernels.nix b/pkgs/os-specific/linux/kernel/sunlight-kernels.nix
> @@ -0,0 +1,69 @@
> [...]
> +      maintainers = with lib.maintainers; [ fortuneteller2k lovesegfault atemu ];
> +      description = "Sunlight Kernel. Built with custom settings and new features built to provide a stable, responsive and smooth desktop experience";
> +      broken = stdenv.isAarch64;
> +    };
> +  } // (args.argsOverride or { }));
> +in
> +{
> +  lts = sunlightKernelFor ltsVariant;

Hi @Atemu,

Yes, i working on main variant.
Now exist lts variant from stable version.

I am the author of this kernel.
This kernel is optimized for desktop responsive and performance improvement with several changes on scheduler.
