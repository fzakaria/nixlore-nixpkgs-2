From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raptor2: enable shared libraries by default
Date: Sun, 24 Jul 2022 18:14:35 +0000
Message-ID: <182727.rc928294527@nixpkgs.nixlore.dev>
In-Reply-To: <182727.rc928292707@nixpkgs.nixlore.dev>
References: <182727@nixpkgs.nixlore.dev> <182727.rc928292707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182727#discussion_r928294527
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librdf/raptor2.nix b/pkgs/development/libraries/librdf/raptor2.nix
> @@ -11,6 +23,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-h03IyFH1GHPqajfHBBTb19lCEu+VXzQLGC1wiEGVvgY=";
>    };
>  
> +  cmakeFlags = [
> +    # Build defaults to static libraries.

Sounds reasonable. Asked as https://github.com/dajobe/raptor/pull/53
