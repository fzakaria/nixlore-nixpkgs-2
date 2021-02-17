From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos: reduce build time dependency graph
Date: Wed, 17 Feb 2021 09:15:14 +0000
Message-ID: <113378.rc577443718@nixpkgs.nixlore.dev>
In-Reply-To: <113378.rc577442322@nixpkgs.nixlore.dev>
References: <113378@nixpkgs.nixlore.dev> <113378.rc577442322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113378#discussion_r577443718
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/knightos/z80e/default.nix b/pkgs/development/tools/knightos/z80e/default.nix
> @@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-FQMYHxKxHEP+x98JbGyjaM0OL8QK/p3epsAWvQkv6bc=";
>    };
>  
> +  strictDeps = true;

Right. I'll remove that. I can't test this build due to SDL2 failing to cross-compile to raspberryPi
