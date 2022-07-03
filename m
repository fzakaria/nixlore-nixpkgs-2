From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halide: 10.0.0 -> 14.0.0
Date: Sun, 03 Jul 2022 17:06:11 +0000
Message-ID: <180015.rc912513303@nixpkgs.nixlore.dev>
In-Reply-To: <180015.rc912513230@nixpkgs.nixlore.dev>
References: <180015@nixpkgs.nixlore.dev> <180015.rc912513230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180015#discussion_r912513303
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -30,7 +30,7 @@ llvmPackages.stdenv.mkDerivation rec {
>      sed -i "s/-Werror//" src/CMakeLists.txt

Oh lemme test that too, thx for the review!
