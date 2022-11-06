From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xorg.xorgserver: 1.20.13 -> 21.1.3"
Date: Sun, 06 Nov 2022 22:05:06 +0000
Message-ID: <174140.rc1014900110@nixpkgs.nixlore.dev>
In-Reply-To: <174140.patch.43b7c9611ca8@nixpkgs.nixlore.dev>
References: <174140@nixpkgs.nixlore.dev> <174140.patch.43b7c9611ca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174140#discussion_r1014900110
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
> @@ -218,4 +218,4 @@ mirror://xorg/individual/util/lndir-1.0.3.tar.bz2
>  mirror://xorg/individual/util/makedepend-1.0.6.tar.bz2
>  mirror://xorg/individual/util/util-macros-1.19.3.tar.bz2
>  mirror://xorg/individual/util/xorg-cf-files-1.0.7.tar.bz2
> -mirror://xorg/individual/xserver/xorg-server-21.1.3.tar.xz
> +mirror://xorg/individual/xserver/xorg-server-1.20.13.tar.xz

you forgot to change this to .14, fix in https://github.com/NixOS/nixpkgs/pull/199912
