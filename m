From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-functions-core-tools: 3.0.3785 -> 4.0.4736
Date: Fri, 02 Sep 2022 16:42:11 +0000
Message-ID: <181126.rc961853617@nixpkgs.nixlore.dev>
In-Reply-To: <181126.rc948319907@nixpkgs.nixlore.dev>
References: <181126@nixpkgs.nixlore.dev> <181126.rc948319907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181126#discussion_r961853617
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
> @@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    cp -prd *.dll *.so gozip func $out/bin
> +    cp -prd * gozip func $out/bin

Sorry @jshcmpbll, at the moment I do not remember exactly what was falling, made the PR in june.  Should have written exactly what was failing, before I forgot. But I remember that copying over missing file solved the problem.
