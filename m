From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stdenv: add sparc64 cross-compilation support
Date: Thu, 14 Oct 2021 07:43:25 +0000
Message-ID: <141451.rc728719153@nixpkgs.nixlore.dev>
In-Reply-To: <141451.patch.b03258040adf@nixpkgs.nixlore.dev>
References: <141451@nixpkgs.nixlore.dev> <141451.patch.b03258040adf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141451#discussion_r728719153
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -54,7 +59,7 @@ let
>      "wasm64-wasi" "wasm32-wasi"
>  
>      # Windows
> -    "x86_64-windows" "i686-windows"
> +    "x86_64-windows" "i686-windows" "aarch64-windows"

Is this change related to sparc64?
