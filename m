From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Sat, 17 Oct 2020 11:12:33 +0000
Message-ID: <100120.rc506931966@nixpkgs.nixlore.dev>
In-Reply-To: <100120.rc506594851@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.rc506594851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r506931966
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17911,6 +17911,10 @@ in
>  
>      cpupower = callPackage ../os-specific/linux/cpupower { };
>  
> +    cpupower-gui = python3Packages.callPackage ../os-specific/linux/cpupower/gui.nix {
> +      inherit (pkgs) meson;
> +    };
> +

Sorry, I left it next to cpupower as related. I've now moved it out of the `linuxPackages` section and next to other os-specific applications.
