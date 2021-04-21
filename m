From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: lib/flake
Date: Wed, 21 Apr 2021 07:51:23 +0000
Message-ID: <119967.rc617284111@nixpkgs.nixlore.dev>
In-Reply-To: <119967@nixpkgs.nixlore.dev>
References: <119967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119967#discussion_r617284111
X-GitHub-Login: edolstra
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

We should keep this for compatibility (maybe as a forward, i.e. `lib = lib.lib`).
