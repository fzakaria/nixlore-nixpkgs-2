From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goeland: init at version 0.11.0
Date: Tue, 08 Nov 2022 11:51:20 +0000
Message-ID: <199526.rc1016518397@nixpkgs.nixlore.dev>
In-Reply-To: <199526.patch.e358319a5b5a@nixpkgs.nixlore.dev>
References: <199526@nixpkgs.nixlore.dev> <199526.patch.e358319a5b5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199526#discussion_r1016518397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37932,4 +37932,6 @@ with pkgs;
>    aitrack = libsForQt5.callPackage ../applications/misc/aitrack { };
>  
>    widevine-cdm = callPackage ../applications/networking/browsers/misc/widevine-cdm.nix { };
> +
> +  goeland = callPackage ../applications/misc/goeland { };

same here
