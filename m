From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc/common: add disableGdbPlugin option
Date: Tue, 21 Feb 2023 21:43:06 +0000
Message-ID: <216237.rc1113597885@nixpkgs.nixlore.dev>
In-Reply-To: <216237.rc1113390355@nixpkgs.nixlore.dev>
References: <216237@nixpkgs.nixlore.dev> <216237.rc1113390355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216237#discussion_r1113597885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
> @@ -27,6 +27,7 @@
>  , cloog # unused; just for compat with gcc4, as we override the parameter on some places
>  , buildPackages
>  , libxcrypt
> +, disableGdbPlugin ? enablePlugin

The comment suggests that this option should be named `enabledPlugins` instead.
