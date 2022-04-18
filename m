From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release: remove out-dated attributes
Date: Mon, 18 Apr 2022 18:54:29 +0000
Message-ID: <163053.rc852333372@nixpkgs.nixlore.dev>
In-Reply-To: <163053.patch.69c5bfde1127@nixpkgs.nixlore.dev>
References: <163053@nixpkgs.nixlore.dev> <163053.patch.69c5bfde1127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163053#discussion_r852333372
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -297,40 +297,12 @@ in rec {
> [...]
>      inherit system;
>    });
>  
> -  /*
> -  system_tarball_fuloong2f =
> -    assert builtins.currentSystem == "mips64-linux";
> -    makeSystemTarball {
> -      module = ./modules/installer/cd-dvd/system-tarball-fuloong2f.nix;

maybe remove also this file
