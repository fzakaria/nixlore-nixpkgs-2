From: "syberant" <syberant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitoxide: 0.19.0 -> 0.20.0
Date: Tue, 31 Jan 2023 09:27:22 +0000
Message-ID: <210498.rc1091661531@nixpkgs.nixlore.dev>
In-Reply-To: <210498.r1276792872@nixpkgs.nixlore.dev>
References: <210498@nixpkgs.nixlore.dev> <210498.r1276792872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210498#discussion_r1091661531
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1626,9 +1626,7 @@ with pkgs;
>  
>    gita = python3Packages.callPackage ../applications/version-management/gita { };
>  
> -  gitoxide = callPackage ../applications/version-management/gitoxide {
> -    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
> -  };

Same here.
