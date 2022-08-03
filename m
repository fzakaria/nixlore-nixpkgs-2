From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Cinnamon 5.4
Date: Wed, 03 Aug 2022 12:49:25 +0000
Message-ID: <181918.rc936622482@nixpkgs.nixlore.dev>
In-Reply-To: <181918.rc936531771@nixpkgs.nixlore.dev>
References: <181918@nixpkgs.nixlore.dev> <181918.rc936531771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181918#discussion_r936622482
X-GitHub-Login: bobby285271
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

Yes. I removed the line.
