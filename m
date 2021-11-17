From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] retroarch: 1.8.5 -> 1.9.2
Date: Wed, 17 Nov 2021 16:05:31 +0000
Message-ID: <146295.rc751392318@nixpkgs.nixlore.dev>
In-Reply-To: <146295.rc751368064@nixpkgs.nixlore.dev>
References: <146295@nixpkgs.nixlore.dev> <146295.rc751368064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146295#discussion_r751392318
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
> @@ -558,77 +437,47 @@ in with lib.licenses;
> [...]
> -    src = fetchRetro {
> -      repo = core + "-libretro";
> -      rev = "e5d4a934c60adc6d42a3f87319312aad89595a15";
> -      sha256 = "1zn63yqyrsnsk196v5f3nm7cx41mvsm3icpis1yxbma2r3dk3f89";
> -    };
>      description = "Port of MAME ~2000 to libretro";
> -    license = gpl2Plus;
> +    license = "MAME";

Correction: `lib.licenses` only includes licenses from SPDX, and MAME is not in SPDX list: https://spdx.org/licenses/
