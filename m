From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopuz: 0.14.0 -> 1.2.1
Date: Fri, 20 Nov 2026 05:32:34 +0000
Message-ID: <590474.rc4638869496@nixpkgs.nixlore.dev>
In-Reply-To: <590474.patch.7c231164204d@nixpkgs.nixlore.dev>
References: <590474@nixpkgs.nixlore.dev> <590474.patch.7c231164204d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590474#discussion_r4638869496
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120053234.gebU2dHGHvUjn4-eyhbi9hnGXePzzrURF5wKmJUfpFU@z>

> diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
> @@ -66,111 +93,106 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +
> +      installPhase = ''
> +        runHook preInstall
> +        install -Dm644 -t "$out" target/wasm32-wasip2/plugin/*.wasm
> +        runHook postInstall
> +      '';
> +    };
> +  };

This shouldn't be inline.
