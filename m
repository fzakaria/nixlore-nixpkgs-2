From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linux_xanmod: update and drop obsolete
Date: Mon, 31 Oct 2022 20:32:10 +0000
Message-ID: <198818.rc1009845383@nixpkgs.nixlore.dev>
In-Reply-To: <198818.rc1009774637@nixpkgs.nixlore.dev>
References: <198818@nixpkgs.nixlore.dev> <198818.rc1009774637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198818#discussion_r1009845383
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -836,6 +836,10 @@ mapAliases ({
>    linux_rpi2 = linuxKernel.kernels.linux_rpi2;
>    linux_rpi3 = linuxKernel.kernels.linux_rpi3;
>    linux_rpi4 = linuxKernel.kernels.linux_rpi4;
> +  linux_xanmod_stable = throw "linux_xanmod_stable was removed because it has reached its end of life upstream";
> +  linuxPackages_xanmod_stable = throw "linuxPackages_xanmod_stable was removed because it has reached its end of life upstream";
> +  linux_xanmod_tt = throw "linux_xanmod_tt was removed because upstream no longer offers this option"; # Added 2022-11-01

Well, yes and no, no because it's renamed, and yes because the last version was 5.19 and that's EOL already.
