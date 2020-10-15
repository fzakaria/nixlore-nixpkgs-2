From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Thu, 15 Oct 2020 22:29:22 +0000
Message-ID: <100120.rc505900150@nixpkgs.nixlore.dev>
In-Reply-To: <100120.rc505867716@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.rc505867716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r505900150
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17911,6 +17911,8 @@ in
>  
>      cpupower = callPackage ../os-specific/linux/cpupower { };
>  
> +    cpupower-gui = callPackage ../os-specific/linux/cpupower/gui.nix { };

figured it out, there's a `python3Packages.meson` which was getting picked up instead of the build toolchain
