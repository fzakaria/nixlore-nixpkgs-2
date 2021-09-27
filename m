From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: only embed mono & gecko installers in winePackages.full
Date: Mon, 27 Sep 2021 20:14:01 +0000
Message-ID: <139653.rc717011836@nixpkgs.nixlore.dev>
In-Reply-To: <139653.patch.ba6a2ecc6413@nixpkgs.nixlore.dev>
References: <139653@nixpkgs.nixlore.dev> <139653.patch.ba6a2ecc6413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139653#discussion_r717011836
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
> @@ -2,6 +2,7 @@
>    name, version, src, mingwGccs, monos, geckos, platforms,
>    bison, flex, fontforge, makeWrapper, pkg-config,
>    autoconf, hexdump, perl,
> +  wineRelease,

Is it used in this file?
