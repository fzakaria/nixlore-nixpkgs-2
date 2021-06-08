From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Kernels 2021-06-03
Date: Tue, 08 Jun 2021 14:28:59 +0000
Message-ID: <125469.rc647498847@nixpkgs.nixlore.dev>
In-Reply-To: <125469.rc647464064@nixpkgs.nixlore.dev>
References: <125469@nixpkgs.nixlore.dev> <125469.rc647464064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125469#discussion_r647498847
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20801,9 +20786,7 @@ in
>    # Realtime kernel packages.
>    linuxPackages-rt_5_4 = linuxPackagesFor pkgs.linux-rt_5_4;
>    linuxPackages-rt_5_10 = linuxPackagesFor pkgs.linux-rt_5_10;
> -  linuxPackages-rt_5_11 = linuxPackagesFor pkgs.linux-rt_5_11;
>    linuxPackages-rt = linuxPackages-rt_5_4;
> -  linuxPackages-rt_latest = linuxPackages-rt_5_11;
>    linux-rt = linuxPackages-rt.kernel;
>    linux-rt_latest = linuxPackages-rt_latest.kernel;

Should be fixed now. Was in a hurry yesterday. Thanks for the review @fabianhjr!
