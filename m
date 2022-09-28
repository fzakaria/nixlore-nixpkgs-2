From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] multitail: 6.5.0 -> 6.5.2
Date: Wed, 28 Sep 2022 18:23:19 +0000
Message-ID: <190755.rc982731602@nixpkgs.nixlore.dev>
In-Reply-To: <190755.patch.7f35140d1c0b@nixpkgs.nixlore.dev>
References: <190755@nixpkgs.nixlore.dev> <190755.patch.7f35140d1c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190755#discussion_r982731602
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/multitail/default.nix b/pkgs/tools/misc/multitail/default.nix
> @@ -1,35 +1,29 @@
> [...]
> -  ];
> -
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config cmake ];
>  
>    buildInputs = [ ncurses ];
>  
>    makeFlags = lib.optionals stdenv.isDarwin [ "-f" "makefile.macosx" ];

When you remove this line, then the package compiles and runs on darwin.
