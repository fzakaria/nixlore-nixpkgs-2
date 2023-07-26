From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blisp: init at unstable-2023-06-03
Date: Wed, 26 Jul 2023 01:15:05 +0000
Message-ID: <244979.rc1274264526@nixpkgs.nixlore.dev>
In-Reply-To: <244979.rc1274263346@nixpkgs.nixlore.dev>
References: <244979@nixpkgs.nixlore.dev> <244979.rc1274263346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244979#discussion_r1274264526
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/blisp/default.nix b/pkgs/development/embedded/blisp/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin $out/lib
> +    mv tools/blisp/blisp $out/bin
> +    mv shared/libblisp* $out/lib
> +    mv static/libblisp* $out/lib

Ah yeah, you're right, the stable version didn't for some reason.
