From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosImages: add to pkgs
Date: Fri, 07 Jan 2022 19:59:18 +0000
Message-ID: <153551.rc780496997@nixpkgs.nixlore.dev>
In-Reply-To: <153551.rc780135775@nixpkgs.nixlore.dev>
References: <153551@nixpkgs.nixlore.dev> <153551.rc780135775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153551#discussion_r780496997
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -111,6 +111,16 @@ with pkgs;
>  
>    nix-update-script = callPackage ../common-updater/nix-update.nix { };
>  
> +  ### Push NixOS images into the fixed point

I can also conditionally add this if `hostPlatform.system == targetPlatform.system`
