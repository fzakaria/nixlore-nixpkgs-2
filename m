From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 17.40 -> 21.30
Date: Mon, 05 Sep 2022 08:09:28 +0000
Message-ID: <151019.rc962610129@nixpkgs.nixlore.dev>
In-Reply-To: <151019.rc962367251@nixpkgs.nixlore.dev>
References: <151019@nixpkgs.nixlore.dev> <151019.rc962367251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151019#discussion_r962610129
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amdgpu-pro/default.nix b/pkgs/os-specific/linux/amdgpu-pro/default.nix
> @@ -1,167 +1,206 @@
> [...]
> +  build = "${version}-1290604";
>  
>    src = fetchurl {
> -    url =
> -    "https://www2.ati.com/drivers/linux/ubuntu/amdgpu-pro-${build}.tar.xz";
> -    sha256 = "1c073lp9cq1rc2mddky2r0j2dv9dd167qj02visz37vwaxbm2r5h";
> -    curlOpts = "--referer http://support.amd.com/en-us/kb-articles/Pages/AMD-Radeon-GPU-PRO-Linux-Beta-Driver%e2%80%93Release-Notes.aspx";
> +    url = "https://drivers.amd.com/drivers/linux/amdgpu-pro-${build}-ubuntu-20.04.tar.xz";

not sure if such a file is still available. they have some installer here https://www.amd.com/de/support/linux-drivers
