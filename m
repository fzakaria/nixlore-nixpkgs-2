From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Netclient: init at 0.20.3
Date: Sun, 16 Jul 2023 23:35:39 +0000
Message-ID: <243726.rc1264764163@nixpkgs.nixlore.dev>
In-Reply-To: <243726.rc1264690688@nixpkgs.nixlore.dev>
References: <243726@nixpkgs.nixlore.dev> <243726.rc1264690688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243726#discussion_r1264764163
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33430,8 +33432,8 @@ with pkgs;
>  
>    nerd-font-patcher = callPackage ../applications/misc/nerd-font-patcher { };
>  
> -  netmaker = callPackage ../applications/networking/netmaker {subPackages = ["."];};
> -  netmaker-full = callPackage ../applications/networking/netmaker { };
> +  netmaker = callPackage ../applications/networking/netmaker { };
> +  netclient = callPackage ../applications/networking/netclient {};

@wexder you'll probably still want to add the space between braces here for consistency
