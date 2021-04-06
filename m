From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_xanmod: init at 5.11.10
Date: Tue, 06 Apr 2021 03:24:25 +0000
Message-ID: <112715.c813793943@nixpkgs.nixlore.dev>
In-Reply-To: <112715@nixpkgs.nixlore.dev>
References: <112715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112715#issuecomment-813793943
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> Could you please mark it as broken for aarch64? ofborg's build fails:
> 
> https://logs.nix.ci/?key=nixos/nixpkgs.112715&attempt_id=304f2d41-4544-4094-8dd2-f148a5a4ebc0
> 
> Also:
> 
> > 25 packages failed to build:
> > ```
> > * linuxPackages_xanmod.akvcam
> > 
> > * linuxPackages_xanmod.amdgpu-pro
> > 
> > * linuxPackages_xanmod.anbox
> > 
> > * linuxPackages_xanmod.ati_drivers_x11
> > 
> > * linuxPackages_xanmod.chipsec
> > 
> > * linuxPackages_xanmod.cryptodev
> > 
> > * linuxPackages_xanmod.dpdk
> > 
> > * linuxPackages_xanmod.ena
> > 
> > * linuxPackages_xanmod.evdi
> > 
> > * linuxPackages_xanmod.mwprocapture
> > 
> > * linuxPackages_xanmod.mxu11x0
> > 
> > * linuxPackages_xanmod.nvidia_x11_beta
> > 
> > * linuxPackages_xanmod.nvidia_x11_legacy340
> > 
> > * linuxPackages_xanmod.nvidia_x11_legacy390
> > 
> > * linuxPackages_xanmod.nvidia_x11_vulkan_beta
> > 
> > * linuxPackages_xanmod.openafs_1_9
> > 
> > * linuxPackages_xanmod.rtl8192eu
> > 
> > * linuxPackages_xanmod.rtl8812au
> > 
> > * linuxPackages_xanmod.rtl8814au
> > 
> > * linuxPackages_xanmod.rtl8821au
> > 
> > * linuxPackages_xanmod.rtl88x2bu
> > 
> > * linuxPackages_xanmod.rtl88xxau-aircrack
> > 
> > * linuxPackages_xanmod.rtlwifi_new
> > 
> > * linuxPackages_xanmod.virtualbox
> > 
> > * linuxPackages_xanmod.virtualboxGuestAdditions
> > ```
> 
> Are these failures legitimate?

Marked as broken on aarch64.

As for the failures, other 5.11 kernels more or less have those failures, only ones I know of have been fixed are `virtualbox` and `rtlwifi_new`.
