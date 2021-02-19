From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gambit: refactor
Date: Fri, 19 Feb 2021 15:34:00 +0000
Message-ID: <113405.rc579273134@nixpkgs.nixlore.dev>
In-Reply-To: <113405.rc577692507@nixpkgs.nixlore.dev>
References: <113405@nixpkgs.nixlore.dev> <113405.rc577692507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113405#discussion_r579273134
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -25,10 +25,11 @@ gccStdenv.mkDerivation rec {
>    inherit src version git-version;
>    bootstrap = gambit-support.gambit-bootstrap;
>  
> +  nativeBuildInputs = [ git autoconf ];

Please see the makefile https://github.com/gambit/gambit/blob/master/makefile.in
