From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddccontrol-db: 20220903 -> 20230124
Date: Wed, 01 Feb 2023 02:22:22 +0000
Message-ID: <213391.rc1092693218@nixpkgs.nixlore.dev>
In-Reply-To: <213391.patch.b7a2f2fcc34d@nixpkgs.nixlore.dev>
References: <213391@nixpkgs.nixlore.dev> <213391.patch.b7a2f2fcc34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213391#discussion_r1092693218
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/ddccontrol-db/default.nix b/pkgs/data/misc/ddccontrol-db/default.nix
> @@ -8,24 +8,21 @@
> [...]
>    '';
>  
>    nativeBuildInputs = [ autoconf automake intltool ];
> -  buildInputs =
> -    [
> -      libtool
> -    ];
> +  buildInputs = [ libtool ];

Can we use autoreconfHook?
