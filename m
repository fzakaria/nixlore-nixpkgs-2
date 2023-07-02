From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mchprs: init at 0.4.1, nixos/mchprs: init module
Date: Sun, 02 Jul 2023 21:18:06 +0000
Message-ID: <240913.rc1249785592@nixpkgs.nixlore.dev>
In-Reply-To: <240913.patch.4f822ac9fd94@nixpkgs.nixlore.dev>
References: <240913@nixpkgs.nixlore.dev> <240913.patch.4f822ac9fd94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240913#discussion_r1249785592
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mchprs/default.nix b/pkgs/games/mchprs/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    zlib
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.CoreFoundation
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +
> +  meta = with lib; {
> +    description = "A multithreaded Minecraft server built for redstone";

```suggestion
    mainProgram = "mchprs";
    description = "A multithreaded Minecraft server built for redstone";
```
