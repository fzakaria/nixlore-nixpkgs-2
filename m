From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rbdoom-3-bfg: init at 1.4.0
Date: Tue, 14 Mar 2023 16:18:43 +0000
Message-ID: <215937.rc1135821292@nixpkgs.nixlore.dev>
In-Reply-To: <215937.rc1134749869@nixpkgs.nixlore.dev>
References: <215937@nixpkgs.nixlore.dev> <215937.rc1134749869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215937#discussion_r1135821292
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

Thanks, that works
