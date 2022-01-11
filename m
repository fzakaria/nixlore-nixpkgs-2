From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git.*: Bump to newer commit
Date: Tue, 11 Jan 2022 09:41:29 +0000
Message-ID: <154465.rc781963796@nixpkgs.nixlore.dev>
In-Reply-To: <154465.patch.4badff49fda9@nixpkgs.nixlore.dev>
References: <154465@nixpkgs.nixlore.dev> <154465.patch.4badff49fda9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154465#discussion_r781963796
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/llvm/default.nix b/pkgs/development/compilers/llvm/git/llvm/default.nix
> @@ -22,7 +23,7 @@
>    || stdenv.isAarch32 # broken for the armv7l builder
>  )
>  , enablePolly ? false
> -}:
> +} @args:

`args` is unused.
