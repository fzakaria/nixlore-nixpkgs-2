From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Fri, 19 Nov 2021 13:00:07 +0000
Message-ID: <137939.rc753170797@nixpkgs.nixlore.dev>
In-Reply-To: <137939.rc753146532@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.rc753146532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r753170797
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -1,10 +1,18 @@
> [...]
> +, libiconv
>  , boost-build
>  , fetchpatch
>  , which
> -, toolset ? /**/ if stdenv.cc.isClang  then "clang"
> -            else if stdenv.cc.isGNU    then "gcc"
> -            else null
> +, toolset ? /**/ if stdenv.cc.isClang then "clang"

Yeah, unfortunately I had formatting on save set up in my editor so everything was reformatted in addition to the actual changes. I think we can go with @adrian-gierakowski version of the PR as he has cleaned this up and close this one.
