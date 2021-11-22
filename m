From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add missing libretro cores
Date: Mon, 22 Nov 2021 23:33:05 +0000
Message-ID: <146958.rc754711330@nixpkgs.nixlore.dev>
In-Reply-To: <146958.patch.0e8e7c819c7d@nixpkgs.nixlore.dev>
References: <146958@nixpkgs.nixlore.dev> <146958.patch.0e8e7c819c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146958#discussion_r754711330
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/hashes.json b/pkgs/misc/emulators/retroarch/hashes.json
> @@ -352,22 +380,22 @@
> [...]
>      },
>      "play": {
>          "owner": "jpd002",
>          "repo": "Play-",
> -        "rev": "b8e16159734c2068db0f2f12b11bc16ef55058ce",
> -        "sha256": "qjp1rEjmDAAB2wXITA3lAS+ERJuZinoneJToYiYRi/w=",
> +        "rev": "6b9cc418004c01a195c78387752cc99245ba54d5",
> +        "sha256": "sha256-7nU5fQ8pQLmKy9Swmshkv2oj+HV0oTcqQ93LfNSq1us=",

Had to update the hash manually here, since the last update has some git module issues that `nix-prefetch-github` is having difficult to parse. This is why the hash here is in the new format (I am using `nix 2.4`).
