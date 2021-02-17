From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gambit: refactor
Date: Wed, 17 Feb 2021 19:33:48 +0000
Message-ID: <113405.rc577888727@nixpkgs.nixlore.dev>
In-Reply-To: <113405.patch.51d59ef7d7d0@nixpkgs.nixlore.dev>
References: <113405@nixpkgs.nixlore.dev> <113405.patch.51d59ef7d7d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113405#discussion_r577888727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -83,15 +84,15 @@ gccStdenv.mkDerivation rec {

/usr/local/opt/openssl@1.1/lib 3 lines above here does not match anything and should be removed or fixed.
