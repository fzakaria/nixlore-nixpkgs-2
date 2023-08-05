From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_11: init
Date: Sat, 05 Aug 2023 14:28:10 +0000
Message-ID: <247259.rc1285066805@nixpkgs.nixlore.dev>
In-Reply-To: <247259.rc1285066194@nixpkgs.nixlore.dev>
References: <247259@nixpkgs.nixlore.dev> <247259.rc1285066194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247259#discussion_r1285066805
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.10.nix b/pkgs/development/compilers/zig/0.10.nix
> @@ -2,53 +2,23 @@
> [...]
>  , fetchFromGitHub
>  , cmake
> -, coreutils
>  , llvmPackages
>  , libxml2
>  , zlib
> -}:
> +, coreutils

the inputs are explicitly listed so I can pass them to `generic.nix` with `import` instead of `callPackage`, to make sure that overrides work correctly
