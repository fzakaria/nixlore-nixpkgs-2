From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Sun, 05 Dec 2021 00:31:37 +0000
Message-ID: <148541.rc762494268@nixpkgs.nixlore.dev>
In-Reply-To: <148541.patch.86f45c7c6f82@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.patch.86f45c7c6f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762494268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1247,6 +1247,7 @@ with pkgs;
>    aptly = callPackage ../tools/misc/aptly { };
>  
>    ArchiSteamFarm = callPackage ../applications/misc/ArchiSteamFarm { };
> +  ASF-ui = callPackage ../applications/misc/ArchiSteamFarm/web-ui { };

I think this should be under ArchiSteamFarm.ui because realistically no one would want to use it without ASF or the service.
