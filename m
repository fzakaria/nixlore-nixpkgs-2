From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photofield: init at 0.10.3
Date: Fri, 02 Jun 2023 16:56:43 +0000
Message-ID: <235265.rc1214608076@nixpkgs.nixlore.dev>
In-Reply-To: <235265.rc1214603935@nixpkgs.nixlore.dev>
References: <235265@nixpkgs.nixlore.dev> <235265.rc1214603935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235265#discussion_r1214608076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5585,6 +5585,8 @@ with pkgs;
>  
>    photon = callPackage ../tools/networking/photon { };
>  
> +  photofield = callPackage ../servers/photofield { };

The sorting is not consistent in many many places right now. It is next to p's which is usually good enough.
