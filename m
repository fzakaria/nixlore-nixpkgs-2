From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: 1.6.1 -> 1.7.0
Date: Sun, 28 May 2023 00:23:33 +0000
Message-ID: <234527.rc1208210010@nixpkgs.nixlore.dev>
In-Reply-To: <234527.rc1208204749@nixpkgs.nixlore.dev>
References: <234527@nixpkgs.nixlore.dev> <234527.rc1208204749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234527#discussion_r1208210010
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
> @@ -14,44 +16,61 @@
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/dgibson/dtc/commit/64a907f08b9bedd89833c1eee674148cff2343c6.patch";
> +      sha256 = "sha256-p2KGS5GW+3uIPgXfuIx6aDC54csM+5FZDkK03t58AL8=";
> +    })
> +
> +    # Fix version in libfdt/meson.build
> +    (fetchpatch {
> +      url = "https://github.com/dgibson/dtc/pull/95/commits/723545ebe9933b90ea58dc125e4987c6bcb04ade.patch";

This has not been merged; others are.
