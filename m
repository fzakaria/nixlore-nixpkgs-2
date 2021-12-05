From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Sun, 05 Dec 2021 01:07:53 +0000
Message-ID: <148541.rc762496501@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc762494268@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc762494268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762496501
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

How can I move an entire derivation to an output from a different one?
