From: "vagnum08" <vagnum08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Fri, 16 Oct 2020 16:55:09 +0000
Message-ID: <100120.rc506601765@nixpkgs.nixlore.dev>
In-Reply-To: <100120.rc506594851@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.rc506594851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r506601765
X-GitHub-Login: vagnum08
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

That's correct. It doesn't depend on a specific kernel either.
