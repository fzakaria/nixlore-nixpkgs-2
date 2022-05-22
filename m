From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box64: init at 0.1.8
Date: Sun, 22 May 2022 20:10:56 +0000
Message-ID: <173987.rc878919726@nixpkgs.nixlore.dev>
In-Reply-To: <173987.patch.ba114c44650d@nixpkgs.nixlore.dev>
References: <173987@nixpkgs.nixlore.dev> <173987.patch.ba114c44650d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173987#discussion_r878919726
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/box64/default.nix b/pkgs/applications/emulators/box64/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      "-DNOALIGN=1"
> +    ]
> +  );
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp box64 $out/bin/box64

use `install`
