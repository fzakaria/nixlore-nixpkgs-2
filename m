From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athens: init at 2.0.0-beta.3
Date: Tue, 30 Nov 2021 16:15:51 +0000
Message-ID: <148026.rc759440494@nixpkgs.nixlore.dev>
In-Reply-To: <148026.patch.2cd44864e37e@nixpkgs.nixlore.dev>
References: <148026@nixpkgs.nixlore.dev> <148026.patch.2cd44864e37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148026#discussion_r759440494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24072,6 +24072,8 @@ with pkgs;
>  
>    artha = callPackage ../applications/misc/artha { };
>  
> +  athens-beta-bin = callPackage ../applications/misc/athens/beta.nix { };

Is there an athens or athens-beta package? If not we would just short it to athens. Also if a directory only contains one nix file it is usually called default.nix which can also be ommited.
