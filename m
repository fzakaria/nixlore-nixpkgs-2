From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Replace lisp-modules with implementation based on github:uthar/nix-cl
Date: Sun, 19 Feb 2023 17:23:56 +0000
Message-ID: <216051.rc1111287750@nixpkgs.nixlore.dev>
In-Reply-To: <216051.rc1111250572@nixpkgs.nixlore.dev>
References: <216051@nixpkgs.nixlore.dev> <216051.rc1111250572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216051#discussion_r1111287750
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/default.nix b/pkgs/applications/science/math/sage/default.nix
> @@ -129,7 +129,7 @@ let
>    singular = pkgs.singular.override { inherit flint; };
>  
>    maxima = pkgs.maxima.override {
> -    lisp-compiler = pkgs.ecl.override {
> +    lisp-compiler = pkgs.ecl.pkg.override {

I will fix it
