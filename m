From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.e1000e: 3.3.5.3 -> 3.8.4
Date: Mon, 06 Jul 2020 10:28:01 +0000
Message-ID: <91444.rc450130254@nixpkgs.nixlore.dev>
In-Reply-To: <91444.rc450127479@nixpkgs.nixlore.dev>
References: <91444@nixpkgs.nixlore.dev> <91444.rc450127479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91444#discussion_r450130254
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/e1000e/default.nix b/pkgs/os-specific/linux/e1000e/default.nix
> @@ -4,19 +4,19 @@ assert stdenv.lib.versionOlder kernel.version "4.10";
> [...]
>  
>    hardeningDisable = [ "pic" ];
>  
>    configurePhase = ''
>      cd src
>      kernel_version=${kernel.modDirVersion}
> -    sed -i -e 's|/lib/modules|${kernel.dev}/lib/modules|' Makefile
> +    sed -i -e 's|/lib/modules|${kernel.dev}/lib/modules|' Makefile common.mk

I included the suggested changes in 587bb6eace2. Please resolve this conversation if you like the new version.
