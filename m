From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: lib/flake
Date: Fri, 23 Apr 2021 13:41:15 +0000
Message-ID: <119967.rc619229333@nixpkgs.nixlore.dev>
In-Reply-To: <119967.rc617284111@nixpkgs.nixlore.dev>
References: <119967@nixpkgs.nixlore.dev> <119967.rc617284111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119967#discussion_r619229333
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -3,14 +3,14 @@
> [...]
> +
> +  outputs = { self, lib }:
>      let
>        jobs = import ./pkgs/top-level/release.nix {
>          nixpkgs = self;
>        };
>  
> -      lib = import ./lib;

done
