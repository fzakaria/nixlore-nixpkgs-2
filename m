From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: only embed mono & gecko installers in winePackages.full
Date: Mon, 27 Sep 2021 20:30:28 +0000
Message-ID: <139653.rc717022848@nixpkgs.nixlore.dev>
In-Reply-To: <139653.rc717011836@nixpkgs.nixlore.dev>
References: <139653@nixpkgs.nixlore.dev> <139653.rc717011836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139653#discussion_r717022848
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
> @@ -2,6 +2,7 @@
>    name, version, src, mingwGccs, monos, geckos, platforms,
>    bison, flex, fontforge, makeWrapper, pkg-config,
>    autoconf, hexdump, perl,
> +  wineRelease,

Good catch. That commit isn't supposed to be here anymore, thanks!
