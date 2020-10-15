From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Thu, 15 Oct 2020 22:31:48 +0000
Message-ID: <100120.rc505900976@nixpkgs.nixlore.dev>
In-Reply-To: <100120.rc505867716@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.rc505867716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r505900976
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17911,6 +17911,8 @@ in
>  
>      cpupower = callPackage ../os-specific/linux/cpupower { };
>  
> +    cpupower-gui = callPackage ../os-specific/linux/cpupower/gui.nix { };

https://gist.github.com/a6a76b53a1a4b33dc857251d5e2cedb3 with `cpupower-gui = callPackage ../os-specific/linux/cpupower/gui.nix { };` works.
https://gist.github.com/ba4aefda50d89ee0413cdc477b0a340d with `cpupower-gui = python3Packages.callPackage ../os-specific/linux/cpupower/gui.nix { };` doesn't, failing with the above error.
