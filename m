From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] retroarch: 1.8.5 -> 1.9.2
Date: Wed, 17 Nov 2021 15:41:44 +0000
Message-ID: <146295.rc751368376@nixpkgs.nixlore.dev>
In-Reply-To: <146295.patch.1bf3720f78f0@nixpkgs.nixlore.dev>
References: <146295@nixpkgs.nixlore.dev> <146295.patch.1bf3720f78f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146295#discussion_r751368376
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
> @@ -558,77 +437,47 @@ in with lib.licenses;
> [...]
> -    src = fetchRetro {
> -      repo = core + "-libretro";
> -      rev = "82596014905ad38c80c9eb322ab08c625d1d92cd";
> -      sha256 = "17dp2rz6p7q7nr0lajn3vhk9ghngxz16f7c6c87r6wgsy4y3xw0m";
> -    };
>      description = "Port of MAME ~2003 to libretro";
> -    license = gpl2Plus;
> +    license = "MAME";

Same license issue
