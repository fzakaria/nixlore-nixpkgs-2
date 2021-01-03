From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Start to break up static overlay
Date: Sun, 03 Jan 2021 17:56:31 +0000
Message-ID: <107238.rc551035712@nixpkgs.nixlore.dev>
In-Reply-To: <107238.rc546454453@nixpkgs.nixlore.dev>
References: <107238@nixpkgs.nixlore.dev> <107238.rc546454453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107238#discussion_r551035712
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/10/default.nix b/pkgs/development/compilers/gcc/10/default.nix
> @@ -7,7 +7,7 @@
>  , profiledCompiler ? false
>  , langJit ? false
>  , staticCompiler ? false
> -, enableShared ? true
> +, enableShared ? !stdenv.hostPlatform.isStatic

OK not doing this for now.
