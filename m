From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-top: init at unstable-2017-10-16
Date: Sat, 23 Jul 2022 21:08:56 +0000
Message-ID: <180887.rc928165279@nixpkgs.nixlore.dev>
In-Reply-To: <180887.patch.9ac130850aed@nixpkgs.nixlore.dev>
References: <180887@nixpkgs.nixlore.dev> <180887.patch.9ac130850aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180887#discussion_r928165279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35947,4 +35947,6 @@ with pkgs;
>    swift-corelibs-libdispatch = callPackage ../development/libraries/swift-corelibs-libdispatch { };
>  
>    swaysettings = callPackage ../applications/misc/swaysettings { };
> +
> +  rofi-top = callPackage ../applications/misc/rofi-top { };

Please sort this.
