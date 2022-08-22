From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-toolchain: partially unbreak by making Ada support optional
Date: Mon, 22 Aug 2022 06:49:26 +0000
Message-ID: <187068.rc951070065@nixpkgs.nixlore.dev>
In-Reply-To: <187068.rc950771376@nixpkgs.nixlore.dev>
References: <187068@nixpkgs.nixlore.dev> <187068.rc950771376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187068#discussion_r951070065
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -8,11 +8,13 @@ let
> [...]
> -    , gnat11
> +    , gnat12
> +    , gcc
>      , lib
>      , perl
>      , stdenvNoCC
>      , zlib
> +    , enableAda ? false

Fixed. Thanks!
