From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Cinnamon 5.4
Date: Wed, 03 Aug 2022 11:04:30 +0000
Message-ID: <181918.rc936531771@nixpkgs.nixlore.dev>
In-Reply-To: <181918.patch.be91726358a4@nixpkgs.nixlore.dev>
References: <181918@nixpkgs.nixlore.dev> <181918.patch.be91726358a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181918#discussion_r936531771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
> @@ -47,41 +48,52 @@
> [...]
> -    (fetchpatch {
> -      url = "https://github.com/linuxmint/cinnamon/commit/77ed66050f7df889fcb7a10b702c7b8bcdeaa130.patch";
> -      sha256 = "sha256-OegLxz6Xr/nxVwVOAd2oOY62ohZ3r6uYn1+YED5EBHQ=";
> -    })
>    ];
>  
>    buildInputs = [
>      # TODO: review if we really need this all

Is this then resolved?
