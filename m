From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Fri, 28 May 2021 19:24:05 +0000
Message-ID: <123401.rc641772392@nixpkgs.nixlore.dev>
In-Reply-To: <123401.rc637559400@nixpkgs.nixlore.dev>
References: <123401@nixpkgs.nixlore.dev> <123401.rc637559400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123401#discussion_r641772392
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20154,490 +20154,107 @@ in
> [...]
> +  linux_5_4 = linuxKernel.kernels.linux_5_4;
> +  linux-rt_5_4 = linuxKernel.kernels.linux_rt_5_4;
> +  linux_5_10 = linuxKernel.kernels.linux_5_10;
> +  linux-rt_5_10 = linuxKernel.kernels.linux_rt_5_10;
> +  linux_5_11 = linuxKernel.kernels.linux_5_11;
> +  linux_5_12 = linuxKernel.kernels.linux_5_12;
> +  linux-rt_5_11 = linuxKernel.kernels.linux_rt_5_11;
> +  # ------

I don't think exposing the old `linuxPackages*` package sets is too bad. It would also avoid having users needing to update their configuration.nix
