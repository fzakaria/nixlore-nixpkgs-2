From: "equill" <equill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sbcl: Small fixes around the phase definitions
Date: Sat, 20 Feb 2021 14:12:04 +0000
Message-ID: <113390.rc579662217@nixpkgs.nixlore.dev>
In-Reply-To: <113390.rc577573183@nixpkgs.nixlore.dev>
References: <113390@nixpkgs.nixlore.dev> <113390.rc577573183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113390#discussion_r579662217
X-GitHub-Login: equill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/common.nix b/pkgs/development/compilers/sbcl/common.nix
> @@ -22,11 +22,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [texinfo];
>  
> -  patchPhase = ''
> -    echo '"${version}.nixos"' > version.lisp-expr

It's not a hill I'm eager to die on, so I've reinstated that line.
