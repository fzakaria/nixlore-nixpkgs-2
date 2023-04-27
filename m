From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: tighten platform flags special-case for aarch64-darwin
Date: Thu, 27 Apr 2023 21:56:11 +0000
Message-ID: <225328.rc1179716765@nixpkgs.nixlore.dev>
In-Reply-To: <225328.rc1179714676@nixpkgs.nixlore.dev>
References: <225328@nixpkgs.nixlore.dev> <225328.rc1179714676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225328#discussion_r1179716765
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/platform-flags.nix b/pkgs/development/compilers/gcc/common/platform-flags.nix
> @@ -3,10 +3,13 @@
>  let
>    gcc = targetPlatform.gcc or {};
>    p =  gcc
> +  isAarch64Darwin = targetPlatform.isDarwin && targetPlatform.isAarch64;

Of course, thank you.
