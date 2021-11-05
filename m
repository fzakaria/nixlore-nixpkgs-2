From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update Raspberry Pi packages
Date: Fri, 05 Nov 2021 00:47:10 +0000
Message-ID: <144649.rc743320454@nixpkgs.nixlore.dev>
In-Reply-To: <144649.rc743167188@nixpkgs.nixlore.dev>
References: <144649@nixpkgs.nixlore.dev> <144649.rc743167188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144649#discussion_r743320454
X-GitHub-Login: leo60228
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

This was for consistency with `linux_rpi0`, which was added in #68265.
