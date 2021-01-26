From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/disnix nixos/dysnomia: drop modules
Date: Tue, 26 Jan 2021 09:35:16 +0000
Message-ID: <110799.rc564369796@nixpkgs.nixlore.dev>
In-Reply-To: <110799.patch.a3f4db867900@nixpkgs.nixlore.dev>
References: <110799@nixpkgs.nixlore.dev> <110799.patch.a3f4db867900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110799#discussion_r564369796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -28874,18 +28874,6 @@ in
>  
>    solfege = python3Packages.callPackage ../misc/solfege { };
>  
> -  disnix = callPackage ../tools/package-management/disnix { };

Do we need aliases for them in aliases.nix?
