From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/security/wrappers: fix for #98863
Date: Sat, 19 Nov 2022 21:18:55 +0000
Message-ID: <201536.rc1027144692@nixpkgs.nixlore.dev>
In-Reply-To: <201536.patch.c01df3508556@nixpkgs.nixlore.dev>
References: <201536@nixpkgs.nixlore.dev> <201536.patch.c01df3508556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201536#discussion_r1027144692
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -41,7 +39,7 @@ let
>        };
>      options.permissions = lib.mkOption
>        { type = fileModeType;
> -        default  = "u+rx,g+x,o+x";
> +        default  = "u+x,g+x,o+x";
>          example = "a+rx";
>          description = lib.mdDoc ''
>            The permissions of the wrapper program. The format is that of a

This is no longer _strictly_ true, right? Maybe at least change the example?
