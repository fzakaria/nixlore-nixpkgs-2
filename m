From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-toolchain: partially unbreak by making Ada support optional
Date: Tue, 23 Aug 2022 04:58:43 +0000
Message-ID: <187068.rc952152573@nixpkgs.nixlore.dev>
In-Reply-To: <187068.patch.085479354288@nixpkgs.nixlore.dev>
References: <187068@nixpkgs.nixlore.dev> <187068.patch.085479354288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187068#discussion_r952152573
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -9,10 +9,12 @@ let
> [...]
>      , git
>      , gnat11
> +    , gcc
>      , lib
>      , perl
>      , stdenvNoCC
>      , zlib
> +    , withAda ? false

Change default to true.
