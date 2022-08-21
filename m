From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-toolchain: partially unbreak by making Ada support optional
Date: Sun, 21 Aug 2022 01:34:15 +0000
Message-ID: <187068.rc950771376@nixpkgs.nixlore.dev>
In-Reply-To: <187068.patch.085479354288@nixpkgs.nixlore.dev>
References: <187068@nixpkgs.nixlore.dev> <187068.patch.085479354288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187068#discussion_r950771376
X-GitHub-Login: SuperSandro2000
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

```suggestion
    , withAda ? false
```
