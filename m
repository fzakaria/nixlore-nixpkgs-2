From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Thu, 26 Jan 2023 18:15:36 +0000
Message-ID: <212328.rc1088191531@nixpkgs.nixlore.dev>
In-Reply-To: <212328.rc1087608331@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev> <212328.rc1087608331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1088191531
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/package.nix b/pkgs/development/libraries/flutter-engine/package.nix
> @@ -0,0 +1,417 @@
> [...]
> +                --target-dir $runtimeMode \
> +                --target-os ${targetOS} \
> +                ${optionalString args'.enableFontconfig "--enable-fontconfig"} \
> +                ${optionalString (targetOS != "wasm") "--${targetOS}-cpu ${targetCPU}"} \
> +                ''${configureFlags[@]}
> +            '';
> +
> +            buildPhase = ''

Tried that and it does nothing.
