From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_idris2:_0.3.0_=E2=86=92_0.4.0?=
Date: Wed, 23 Jun 2021 21:58:12 +0000
Message-ID: <127948.rc657489089@nixpkgs.nixlore.dev>
In-Reply-To: <127948.rc657486704@nixpkgs.nixlore.dev>
References: <127948@nixpkgs.nixlore.dev> <127948.rc657486704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127948#discussion_r657489089
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -26,9 +33,9 @@ stdenv.mkDerivation rec {
>      ++ lib.optional stdenv.isDarwin "OS=";
>  
>    # The name of the main executable of pkgs.chez is `scheme`
> -  buildFlags = [ "bootstrap-build" "SCHEME=scheme" ];
> +  buildFlags = [ "bootstrap" "SCHEME=scheme" ];
>  
> -  checkTarget = "bootstrap-test";
> +  checkTarget = "test";

plus bootstrap-test has been removed
