From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: remove 5.18
Date: Sun, 18 Sep 2022 10:21:16 +0000
Message-ID: <191672.rc973696307@nixpkgs.nixlore.dev>
In-Reply-To: <191672.rc973694641@nixpkgs.nixlore.dev>
References: <191672@nixpkgs.nixlore.dev> <191672.rc973694641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191672#discussion_r973696307
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -228,7 +228,7 @@ in {
>    zfsUnstable = common {
>      # check the release notes for compatible kernels
>      kernelCompatible = kernel.kernelOlder "5.19";
> -    latestCompatibleLinuxPackages = linuxPackages_5_18;

I just opened https://github.com/openzfs/zfs/issues/13916. Hopefully this will get the ball rolling.
