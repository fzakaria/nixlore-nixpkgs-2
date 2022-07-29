From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-watcom-v2-unwrapped: unstable-2022-05-04 -> unstable-2022-05-25
Date: Fri, 29 Jul 2022 15:18:29 +0000
Message-ID: <174466.rc933377635@nixpkgs.nixlore.dev>
In-Reply-To: <174466.rc933359820@nixpkgs.nixlore.dev>
References: <174466@nixpkgs.nixlore.dev> <174466.rc933359820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174466#discussion_r933377635
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/open-watcom/v2.nix b/pkgs/development/compilers/open-watcom/v2.nix
> @@ -12,14 +12,14 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "open-watcom-v2";

This is missing the corresponding changes in `bin.nix` and `wrapper.nix` for consistency and the derivation names to make any sense, otherwise the wrapped ones will inherit the `-unwrapped` suffix.
