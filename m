From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: 0.8.5 -> 0.9.1
Date: Wed, 24 Mar 2021 23:32:36 +0000
Message-ID: <117512.rc600941735@nixpkgs.nixlore.dev>
In-Reply-To: <117512.patch.1ab59fc71641@nixpkgs.nixlore.dev>
References: <117512@nixpkgs.nixlore.dev> <117512.patch.1ab59fc71641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117512#discussion_r600941735
X-GitHub-Login: SuperSandro2000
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

Can you mark it broken for aarch and set the arch to either x86_64 only or all?
