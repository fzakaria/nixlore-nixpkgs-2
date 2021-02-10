From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltk: build with cmake and fix license
Date: Wed, 10 Feb 2021 19:19:26 +0000
Message-ID: <112307.rc574007857@nixpkgs.nixlore.dev>
In-Reply-To: <112307.rc571717222@nixpkgs.nixlore.dev>
References: <112307@nixpkgs.nixlore.dev> <112307.rc571717222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112307#discussion_r574007857
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13605,13 +13605,13 @@ in
>  
>    flite = callPackage ../development/libraries/flite { };
>  
> -  fltk13 = callPackage ../development/libraries/fltk {
> +  inherit (callPackage ../development/libraries/fltk {

I couldn't figure out another way that works. If you have an example of another package that does this, it would be much-appreciated.
