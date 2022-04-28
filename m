From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.openswoole: init at 4.11.1
Date: Thu, 28 Apr 2022 19:02:01 +0000
Message-ID: <168149.rc861225597@nixpkgs.nixlore.dev>
In-Reply-To: <168149.patch.81b77fd3847a@nixpkgs.nixlore.dev>
References: <168149@nixpkgs.nixlore.dev> <168149.patch.81b77fd3847a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168149#discussion_r861225597
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/openswoole/default.nix b/pkgs/development/php-packages/openswoole/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, stdenv, buildPecl, php, valgrind, pcre2 }:
> +
> +buildPecl {
> +  pname = "openswoole";
> +
> +  version = "4.11.1";
> +   sha256 = "sha256-Rhoa4ny86dwB3e86/1W30AlDGRUDYjK8RusquKF5Izg=";

Why is this indented with 3 spaces when other things in the same scope/block is indented with two spaces?
