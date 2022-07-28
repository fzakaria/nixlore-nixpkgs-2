From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages*.xmm7360-pci: drop
Date: Thu, 28 Jul 2022 10:21:37 +0000
Message-ID: <183273.rc932042822@nixpkgs.nixlore.dev>
In-Reply-To: <183273.patch.eb83c0dd3f62@nixpkgs.nixlore.dev>
References: <183273@nixpkgs.nixlore.dev> <183273.patch.eb83c0dd3f62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183273#discussion_r932042822
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -483,7 +483,7 @@ in {
>  
>      x86_energy_perf_policy = callPackage ../os-specific/linux/x86_energy_perf_policy { };
>  
> -    xmm7360-pci = callPackage ../os-specific/linux/xmm7360-pci { };
> +    xmm7360-pci = throw "Support for 7360 was added to the iosm mainline kernel module";

```suggestion
    xmm7360-pci = throw "Support for the XMM7360 WWAN card was added to the iosm kmod in mainline kernel version 5.18";
```
