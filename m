From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update Raspberry Pi packages
Date: Fri, 31 Dec 2021 03:52:52 +0000
Message-ID: <144649.rc776919312@nixpkgs.nixlore.dev>
In-Reply-To: <144649.rc743167188@nixpkgs.nixlore.dev>
References: <144649@nixpkgs.nixlore.dev> <144649.rc743167188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144649#discussion_r776919312
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -455,6 +455,8 @@ mapAliases ({
>    links = links2; # added 2016-01-31
>    linux_rpi0 = linuxKernel.kernels.linux_rpi1;
>    linuxPackages_rpi0 = linuxKernel.packages.linux_rpi1;
> +  linux_rpi02w = linuxKernel.kernels.linux_rpi3;
> +  linuxPackages_rpi02w = linuxKernel.packages.linux_rpi3;

I think we should add it for consistency, and so that it's more straightforward for users.
