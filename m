From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gambit: refactor
Date: Wed, 17 Feb 2021 15:12:20 +0000
Message-ID: <113405.rc577692507@nixpkgs.nixlore.dev>
In-Reply-To: <113405.patch.51d59ef7d7d0@nixpkgs.nixlore.dev>
References: <113405@nixpkgs.nixlore.dev> <113405.patch.51d59ef7d7d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113405#discussion_r577692507
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -25,10 +25,11 @@ gccStdenv.mkDerivation rec {
>    inherit src version git-version;
>    bootstrap = gambit-support.gambit-bootstrap;
>  
> +  nativeBuildInputs = [ git autoconf ];

Do we need git here or do we need to fake the information it exctracts?
