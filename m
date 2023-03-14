From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rbdoom-3-bfg: init at 1.4.0
Date: Tue, 14 Mar 2023 03:46:22 +0000
Message-ID: <215937.rc1134895054@nixpkgs.nixlore.dev>
In-Reply-To: <215937.rc1134749869@nixpkgs.nixlore.dev>
References: <215937@nixpkgs.nixlore.dev> <215937.rc1134749869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215937#discussion_r1134895054
X-GitHub-Login: Zaechus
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

Wasn't able to get it to build with `-DUSE_SYSTEM_LIBJPEG=ON` due to `jpegint.h` not being found. I believe the fix is in RBDOOM-3-BFG master branch, but for now it doesn't work.
