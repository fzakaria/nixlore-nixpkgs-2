From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] retroarch: 1.8.5 -> 1.9.2
Date: Wed, 17 Nov 2021 15:41:25 +0000
Message-ID: <146295.rc751368064@nixpkgs.nixlore.dev>
In-Reply-To: <146295.patch.1bf3720f78f0@nixpkgs.nixlore.dev>
References: <146295@nixpkgs.nixlore.dev> <146295.patch.1bf3720f78f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146295#discussion_r751368064
X-GitHub-Login: lucasew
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

I think it would be better to create the license then reference that variable here
