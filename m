From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Kernels 2021-06-03
Date: Tue, 08 Jun 2021 13:53:11 +0000
Message-ID: <125469.rc647464064@nixpkgs.nixlore.dev>
In-Reply-To: <125469.patch.73f7db3ecd9f@nixpkgs.nixlore.dev>
References: <125469@nixpkgs.nixlore.dev> <125469.patch.73f7db3ecd9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125469#discussion_r647464064
X-GitHub-Login: fabianhjr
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

While `linuxPackages-rt_5_11` is going to be removed alongside 5.11 I don't think `linuxPackages-rt_latest` should be removed, it should be repointed to the latest version either 5.10 or 5.12?
