From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: add latestCompatibleLinuxPackages option
Date: Sat, 19 Jun 2021 17:57:43 +0000
Message-ID: <126980.rc654822950@nixpkgs.nixlore.dev>
In-Reply-To: <126980.rc654769703@nixpkgs.nixlore.dev>
References: <126980@nixpkgs.nixlore.dev> <126980.rc654769703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126980#discussion_r654822950
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -195,6 +199,7 @@ in {
>    zfsStable = common {
>      # check the release notes for compatible kernels
>      kernelCompatible = kernel.kernelAtLeast "3.10" && kernel.kernelOlder "5.12";
> +    latestCompatibleLinuxPackages = pkgs.linuxPackages_5_10;

Yes, but we removed it because it was EOL
