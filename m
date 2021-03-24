From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: 0.8.5 -> 0.9.1
Date: Wed, 24 Mar 2021 23:48:57 +0000
Message-ID: <117512.rc600947643@nixpkgs.nixlore.dev>
In-Reply-To: <117512.rc600941735@nixpkgs.nixlore.dev>
References: <117512@nixpkgs.nixlore.dev> <117512.rc600941735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117512#discussion_r600947643
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/igraph/default.nix b/pkgs/development/libraries/igraph/default.nix
> @@ -29,7 +53,7 @@ stdenv.mkDerivation rec {
>    meta = {
>      description = "The network analysis package";
>      homepage = "https://igraph.org/";
> -    license = lib.licenses.gpl2;
> +    license = lib.licenses.gpl2Plus;
>      # NB: Known to fail tests on aarch64.
>      platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;

I actually want to make it run on aarch64. There's an upstream issue: https://github.com/igraph/igraph/issues/1694
