From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luarocks: 3.8.0 -> 3.9.0
Date: Tue, 07 Jun 2022 08:33:33 +0000
Message-ID: <176375.rc890935384@nixpkgs.nixlore.dev>
In-Reply-To: <176375.rc890789919@nixpkgs.nixlore.dev>
References: <176375@nixpkgs.nixlore.dev> <176375.rc890789919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176375#discussion_r890935384
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -332,15 +332,23 @@ with prev;
> [...]
> +    pname = "libluv";
> +    inherit (prev.luv) version meta src;
>  
>        cmakeFlags = [
>          "-DBUILD_SHARED_LIBS=ON"
>          "-DBUILD_MODULE=OFF"
> -        "-DWITH_SHARED_LIBUV=ON"
> +        "-DWITH_SHARED_LIBUV=TOTO"

good catch. I was testing at some point because libluv wasn't taking into account my changes. Thanks for the review, much appreciated.
