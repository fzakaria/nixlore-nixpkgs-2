From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8812au: 5.9.3.2.20210427 -> 5.15.6.20210629
Date: Thu, 25 Aug 2022 13:03:33 +0000
Message-ID: <182177.rc954940765@nixpkgs.nixlore.dev>
In-Reply-To: <182177.patch.a457ddf7f0c3@nixpkgs.nixlore.dev>
References: <182177@nixpkgs.nixlore.dev> <182177.patch.a457ddf7f0c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182177#discussion_r954940765
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8812au/default.nix b/pkgs/os-specific/linux/rtl8812au/default.nix
> @@ -46,10 +44,10 @@ stdenv.mkDerivation rec {
> [...]
>      description = "Driver for Realtek 802.11ac, rtl8812au, provides the 8812au mod";
> -    homepage = "https://github.com/gordboy/rtl8812au-5.9.3.2";
> +    homepage = "https://github.com/morrownr/8812au-20210629";
>      license = licenses.gpl2Only;
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ fortuneteller2k ];
> -    broken = kernel.kernelOlder "4.10" || kernel.kernelAtLeast "5.15" || kernel.isHardened;
> +    broken = kernel.kernelOlder "4.10" || kernel.isHardened;

The broken marking here is imprecise and needs to be updated.
Run nixpkgs-review (without broken), re-catalog the broken packages, and update this.
