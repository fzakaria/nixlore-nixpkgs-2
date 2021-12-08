From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Wed, 08 Dec 2021 01:26:21 +0000
Message-ID: <148541.rc764482467@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc762494268@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc762494268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r764482467
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1247,6 +1247,7 @@ with pkgs;
>    aptly = callPackage ../tools/misc/aptly { };
>  
>    ArchiSteamFarm = callPackage ../applications/misc/ArchiSteamFarm { };
> +  ASF-ui = callPackage ../applications/misc/ArchiSteamFarm/web-ui { };

I've pushed [code that should work](https://github.com/NixOS/nixpkgs/blob/fa97f032d4ac9be0aab78c481b83117d6eca01ed/pkgs/applications/misc/ArchiSteamFarm/default.nix#L46), but it keeps popping an error with this:
```
/nix/store/06nwjwvv21bp884l3nhm3dyyj01gwizx-archisteamfarm-5.2.0.10.drv' failed to produce output path for output 'ui' at '/nix/store/06nwjwvv21bp884l3nhm3dyyj01gwizx-archisteamfarm-5.2.0.10.drv.chroot/nix/store/vapfgr38zq9qyq9qygcaj0wasihmyn2y-archisteamfarm-5.2.0.10-ui
```
