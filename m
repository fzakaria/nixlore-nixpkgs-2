From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release: remove out-dated attributes
Date: Mon, 18 Apr 2022 18:54:44 +0000
Message-ID: <163053.rc852333533@nixpkgs.nixlore.dev>
In-Reply-To: <163053.patch.69c5bfde1127@nixpkgs.nixlore.dev>
References: <163053@nixpkgs.nixlore.dev> <163053.patch.69c5bfde1127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163053#discussion_r852333533
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -297,40 +297,12 @@ in rec {
> [...]
> -      module = ./modules/installer/cd-dvd/system-tarball-fuloong2f.nix;
> -      system = "mips64-linux";
> -    };
> -
> -  system_tarball_sheevaplug =
> -    assert builtins.currentSystem == "armv5tel-linux";
> -    makeSystemTarball {
> -      module = ./modules/installer/cd-dvd/system-tarball-sheevaplug.nix;

and this one could also be removed probably
