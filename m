From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] retroarch: 1.9.13.2 -> 1.9.14; libretro: unstable-2021-11-22 -> unstable-2021-12-06
Date: Mon, 06 Dec 2021 20:01:52 +0000
Message-ID: <149114.rc763343076@nixpkgs.nixlore.dev>
In-Reply-To: <149114.patch.50d554c765fd@nixpkgs.nixlore.dev>
References: <149114@nixpkgs.nixlore.dev> <149114.patch.50d554c765fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149114#discussion_r763343076
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
> @@ -536,25 +535,20 @@ in
> [...]
>      core = "mame2016";
> -    patches = [
> -      (fetchpatch {
> -        name = "fix_mame_build_on_make-4.3.patch";
> -        url = "https://github.com/libretro/mame2016-libretro/commit/5874fae3d124f5e7c8a91634f5473a8eac902e47.patch";
> -        sha256 = "061f1lcm72glksf475ikl8w10pnbgqa7049ylw06nikis2qdjlfn";
> -      })
> -    ];

Merged upstream: https://github.com/libretro/mame2016-libretro/pull/47
