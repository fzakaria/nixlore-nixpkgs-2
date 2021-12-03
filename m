From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athens: init at 2.0.0-beta.3
Date: Fri, 03 Dec 2021 18:32:07 +0000
Message-ID: <148026.rc762159191@nixpkgs.nixlore.dev>
In-Reply-To: <148026.rc759440494@nixpkgs.nixlore.dev>
References: <148026@nixpkgs.nixlore.dev> <148026.rc759440494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148026#discussion_r762159191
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

I don't have an opinion about what version is packaged. I guess it is fine.
