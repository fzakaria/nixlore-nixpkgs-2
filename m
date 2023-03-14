From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rbdoom-3-bfg: init at 1.4.0
Date: Tue, 14 Mar 2023 00:33:53 +0000
Message-ID: <215937.rc1134749869@nixpkgs.nixlore.dev>
In-Reply-To: <215937.patch.c9bef7694e84@nixpkgs.nixlore.dev>
References: <215937@nixpkgs.nixlore.dev> <215937.patch.c9bef7694e84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215937#discussion_r1134749869
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rbdoom-3-bfg/default.nix b/pkgs/games/rbdoom-3-bfg/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    zlib
> +  ];
> +
> +  cmakeDir = "../neo";
> +  cmakeFlags = [
> +    "-DFFMPEG=OFF"
> +    "-DBINKDEC=ON"
> +    "-DUSE_SYSTEM_ZLIB=ON"

Do you think you can enable `-DUSE_SYSTEM_LIBPNG=ON`, `-DUSE_SYSTEM_LIBJPEG=ON`, `-DUSE_SYSTEM_LIBGLEW=ON`, and `-DUSE_SYSTEM_RAPIDJSON=ON` too?

Thank you for this!
