From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Fri, 30 Oct 2020 23:21:13 +0000
Message-ID: <99004.rc515421165@nixpkgs.nixlore.dev>
In-Reply-To: <99004.rc515415270@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev> <99004.rc515415270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#discussion_r515421165
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/bin.nix b/pkgs/data/fonts/iosevka/bin.nix
> @@ -1,28 +1,39 @@
> -{ stdenv, fetchzip }:
> -
> +{ stdenv, fetchzip, genericUpdater, common-updater-scripts }:
>  let
> -  version = "3.4.6";
> -in fetchzip {
> -  name = "iosevka-bin-${version}";
> +  pname = "iosevka-bin";

Oh, there is also [this](https://github.com/NixOS/nixpkgs/pull/101132) now.
