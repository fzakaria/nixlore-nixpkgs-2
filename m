From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lightdm-slick-greeter: init at 1.5.9
Date: Mon, 01 Aug 2022 21:08:14 +0000
Message-ID: <184409.rc934921156@nixpkgs.nixlore.dev>
In-Reply-To: <184409.patch.81e4c5cc151b@nixpkgs.nixlore.dev>
References: <184409@nixpkgs.nixlore.dev> <184409.patch.81e4c5cc151b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184409#discussion_r934921156
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30384,6 +30384,10 @@ with pkgs;
>      inherit (xfce) xfce4-dev-tools;
>    };
>  
> +  lightdm_slick_greeter = callPackage ../applications/display-managers/lightdm-slick-greeter {
> +    inherit (xorg) libX11 libXext;

This isn't required, all packages from `xorg` should be in scope already.
```suggestion
```
