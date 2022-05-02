From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: Fix lib.literalExample deprecation
Date: Mon, 02 May 2022 08:46:29 +0000
Message-ID: <170412.rc862684888@nixpkgs.nixlore.dev>
In-Reply-To: <170412.rc858655157@nixpkgs.nixlore.dev>
References: <170412@nixpkgs.nixlore.dev> <170412.rc858655157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170412#discussion_r862684888
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
> @@ -38,7 +38,7 @@ in
>          default = if pkgs.stdenv.hostPlatform.libc == "glibc"
>            then pkgs.stdenv.cc.libc.bin
>            else pkgs.glibc.bin;
> -        defaultText = literalExample ''
> +        defaultText = lib.literalExpression ''

Sorry; does not warrant waiting for the CI again. Feel free to make a PR.
