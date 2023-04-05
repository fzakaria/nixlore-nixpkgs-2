From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apng2gif, gif2apng, apngopt: init
Date: Wed, 05 Apr 2023 23:22:15 +0000
Message-ID: <223931.rc1159118717@nixpkgs.nixlore.dev>
In-Reply-To: <223931.patch.9f10ac64ef84@nixpkgs.nixlore.dev>
References: <223931@nixpkgs.nixlore.dev> <223931.patch.9f10ac64ef84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223931#discussion_r1159118717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/apngopt/default.nix b/pkgs/tools/graphics/apngopt/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    libpng
> +    zlib
> +    zopfli
> +  ];
> +
> +  preBuild = ''
> +    buildFlagsArray+=("LIBS=-lzopfli -lstdc++ -lpng -lz")
> +  '';

buildFlags does not work here?
