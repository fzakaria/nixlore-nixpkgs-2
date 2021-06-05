From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.lttng-modules: 2.10.5 -> 2.12.6
Date: Sat, 05 Jun 2021 13:54:36 +0000
Message-ID: <125797.rc645993956@nixpkgs.nixlore.dev>
In-Reply-To: <125797.patch.1f0550979d7b@nixpkgs.nixlore.dev>
References: <125797@nixpkgs.nixlore.dev> <125797.patch.1f0550979d7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125797#discussion_r645993956
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lttng-modules/default.nix b/pkgs/os-specific/linux/lttng-modules/default.nix
> @@ -28,11 +27,8 @@ stdenv.mkDerivation rec {
> [...]
>      description = "Linux kernel modules for LTTng tracing";
>      homepage = "https://lttng.org/";
> -    license = with licenses; [ lgpl21 gpl2 mit ];
> +    license = with licenses; [ lgpl21Only gpl2Only mit ];
>      platforms = platforms.linux;
>      maintainers = [ maintainers.bjornfor ];
> -    broken = builtins.compareVersions kernel.version "3.18" == -1
> -      || builtins.compareVersions kernel.version "4.16" == 1;

Temporary, until I get the `nixpkgs-review` result.
