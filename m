From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] retroarch: 1.9.13.2 -> 1.9.14; libretro: unstable-2021-11-22 -> unstable-2021-12-06
Date: Mon, 06 Dec 2021 22:10:16 +0000
Message-ID: <149114.rc763438779@nixpkgs.nixlore.dev>
In-Reply-To: <149114.rc763436521@nixpkgs.nixlore.dev>
References: <149114@nixpkgs.nixlore.dev> <149114.rc763436521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149114#discussion_r763438779
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
> @@ -674,7 +659,6 @@ in
>  
>    pcsx2 = mkLibRetroCore {
>      core = "pcsx2";
> -    version = "unstable-2021-11-27";

It derivates the version from here: https://github.com/NixOS/nixpkgs/pull/149114/files#diff-86029dc4c3d1ca3e77939271748ead9d43e99e83df50a7d368337b59e64b3b30R58.

The only reason this version was set before because when I introduced this core in PR https://github.com/NixOS/nixpkgs/pull/147622 I didn't want to bump all other cores.
