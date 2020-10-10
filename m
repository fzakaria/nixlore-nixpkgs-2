From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sat, 10 Oct 2020 18:41:05 +0000
Message-ID: <100066.rc502819526@nixpkgs.nixlore.dev>
In-Reply-To: <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.patch.f2cb2c447d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r502819526
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/libraries.nix b/pkgs/applications/science/electronics/kicad/libraries.nix
> @@ -1,39 +1,27 @@
> [...]
> -#   version = "unstable";
> -#   libs.symbols = {
> -#     rev = "09f9..";
> -#     sha256 = "...";
> -#   };
> -# };
> -with lib;
> +with stdenv.lib;

https://nix.dev/anti-patterns/language.html#with-attrset-expression
