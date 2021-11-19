From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Fri, 19 Nov 2021 13:52:17 +0000
Message-ID: <137939.rc753206842@nixpkgs.nixlore.dev>
In-Reply-To: <137939.rc753146532@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.rc753146532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r753206842
X-GitHub-Login: adrian-gierakowski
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

Yes, sorry guys, I should have opened a PR by now. I’ll do later today
