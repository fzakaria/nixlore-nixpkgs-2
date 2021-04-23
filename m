From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidjson: make compatible with C++20
Date: Fri, 23 Apr 2021 15:02:42 +0000
Message-ID: <120235.rc619291492@nixpkgs.nixlore.dev>
In-Reply-To: <120235.rc619282000@nixpkgs.nixlore.dev>
References: <120235@nixpkgs.nixlore.dev> <120235.rc619282000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120235#discussion_r619291492
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidjson/default.nix b/pkgs/development/libraries/rapidjson/default.nix
> @@ -11,6 +11,13 @@ stdenv.mkDerivation rec {
>      sha256 = "1jixgb8w97l9gdh3inihz7avz7i770gy2j2irvvlyrq3wi41f5ab";
>    };
>  
> +  patches = [
> +    (builtins.fetchurl {

> re: fetchpatch: was not aware it exists, will do, thanks!

:+1: 

> re: comment: what about "make compatible with C++20" is unclear?

That sound totally clear to me, it would just be nice to have a comment in-code explaining this as well.
