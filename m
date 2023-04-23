From: "simoneruffini" <simoneruffini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] savvycan: init at v208
Date: Sun, 23 Apr 2023 20:18:31 +0000
Message-ID: <226008.rc1174637729@nixpkgs.nixlore.dev>
In-Reply-To: <226008.rc1173422665@nixpkgs.nixlore.dev>
References: <226008@nixpkgs.nixlore.dev> <226008.rc1173422665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226008#discussion_r1174637729
X-GitHub-Login: simoneruffini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28339,6 +28339,8 @@ with pkgs;
>  
>    savepagenow = callPackage ../tools/misc/savepagenow { };
>  
> +  savvycan = libsForQt5.callPackage ../applications/networking/sniffers/savvycan {};
> +

Ok I looked into it and placed the line in the application section. The problem is that there is no correct ordering so I put it in the best available place.
