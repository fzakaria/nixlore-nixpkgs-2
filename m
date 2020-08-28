From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.system76, system76-acpi, system76-io: init at 1.0.x
Date: Fri, 28 Aug 2020 13:24:27 +0000
Message-ID: <96514.rc479285623@nixpkgs.nixlore.dev>
In-Reply-To: <96514.patch.8ea0979284f5@nixpkgs.nixlore.dev>
References: <96514@nixpkgs.nixlore.dev> <96514.patch.8ea0979284f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96514#discussion_r479285623
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17746,6 +17746,12 @@ in
>  
>      systemtap = callPackage ../development/tools/profiling/systemtap { };
>  
> +    system76-dkms = callPackage ../os-specific/linux/system76-dkms { };

Also this is not using the `dkms` backend to compile against the linux kernel, we should probably stick with upstream in terms of naming convention.
