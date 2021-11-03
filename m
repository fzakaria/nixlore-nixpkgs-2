From: "GKasparov" <GKasparov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] picom-next: init at vNext
Date: Wed, 03 Nov 2021 15:05:56 +0000
Message-ID: <142171.rc742036990@nixpkgs.nixlore.dev>
In-Reply-To: <142171.rc742035264@nixpkgs.nixlore.dev>
References: <142171@nixpkgs.nixlore.dev> <142171.rc742035264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142171#discussion_r742036990
X-GitHub-Login: GKasparov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28861,6 +28861,17 @@ with pkgs;
>  
>    picom = callPackage ../applications/window-managers/picom {};
>  
> +  picom-next = picom.overrideAttrs (oldAttrs: rec {
> +    version="vNext";

If so? which version
vNext indicates its the updated next branch. Idk either
