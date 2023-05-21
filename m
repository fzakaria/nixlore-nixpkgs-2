From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: use node18 + other fixes
Date: Sun, 21 May 2023 14:54:40 +0000
Message-ID: <233053.rc1199781074@nixpkgs.nixlore.dev>
In-Reply-To: <233053.patch.94eb60a7d21f@nixpkgs.nixlore.dev>
References: <233053@nixpkgs.nixlore.dev> <233053.patch.94eb60a7d21f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233053#discussion_r1199781074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
> @@ -87,6 +87,13 @@ in
>        description = lib.mdDoc "epgstation package to use";
>      };
>  
> +    ffmpeg = lib.mkOption {

This should be using mkPackageOption
