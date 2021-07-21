From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygame-gui: init at 0.5.7
Date: Wed, 21 Jul 2021 14:16:26 +0000
Message-ID: <130328.rc674014718@nixpkgs.nixlore.dev>
In-Reply-To: <130328.patch.e0640636a801@nixpkgs.nixlore.dev>
References: <130328@nixpkgs.nixlore.dev> <130328.patch.e0640636a801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130328#discussion_r674014718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5992,6 +5992,8 @@ in {
>  
>    pygame_sdl2 = callPackage ../development/python-modules/pygame_sdl2 { };
>  
> +  pygame-gui = callPackage ../development/python-modules/pygame-gui { };

Is this a library or an end user program?
