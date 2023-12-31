From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r8152-udev-rules: init at 2.16.3.20221209
Date: Sun, 31 Dec 2023 13:05:07 +0000
Message-ID: <240973.rc1438881201@nixpkgs.nixlore.dev>
In-Reply-To: <240973.patch.dfa0aa1a464b@nixpkgs.nixlore.dev>
References: <240973@nixpkgs.nixlore.dev> <240973.patch.dfa0aa1a464b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240973#discussion_r1438881201
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28884,6 +28884,8 @@ with pkgs;
>  
>    rtw88-firmware = callPackage ../os-specific/linux/firmware/rtw88-firmware { };
>  
> +  r8152-udev-rules = callPackage ../os-specific/linux/r8152-udev-rules { };
> +

instead of doing this you can also just add the package to `pkgs/by-name` but it's fine either ways just wanted to let you know since it's more comfortable to use the by-name thing.
