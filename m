From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scry: does not build with latest crystal
Date: Mon, 01 Feb 2021 07:55:51 +0000
Message-ID: <111524.rc567620983@nixpkgs.nixlore.dev>
In-Reply-To: <111524.patch.91e0754653e4@nixpkgs.nixlore.dev>
References: <111524@nixpkgs.nixlore.dev> <111524.patch.91e0754653e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111524#discussion_r567620983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9569,7 +9569,7 @@ in
>  
>    icr = callPackage ../development/tools/icr { };
>  
> -  scry = callPackage ../development/tools/scry {};
> +  scry = callPackage ../development/tools/scry { crystal = crystal_0_35; };

You need to change the input in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/scry/default.nix#L1 to crystal.
