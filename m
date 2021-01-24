From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix double quoted strings in meta.description
Date: Sun, 24 Jan 2021 08:55:39 +0000
Message-ID: <108099.c766313511@nixpkgs.nixlore.dev>
In-Reply-To: <108099@nixpkgs.nixlore.dev>
References: <108099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108099#issuecomment-766313511
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Ericson2314 Looking at some of the hash changes, I'm not sure why they are changing, e.g.
> 
> ```diff
> modified   pkgs/development/compilers/stalin/default.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
>  
> -  buildPhase = '' ./build '';
> +  buildPhase = " ./build ";
> ```

These are not equal
