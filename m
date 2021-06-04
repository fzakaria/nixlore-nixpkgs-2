From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faust2: unstable-2020-08-27 -> 2.30.5, faustlive: unstable-dev-2020-08-03 -> 2.5.5
Date: Fri, 04 Jun 2021 21:48:27 +0000
Message-ID: <124063.rc645874678@nixpkgs.nixlore.dev>
In-Reply-To: <124063.rc640153286@nixpkgs.nixlore.dev>
References: <124063@nixpkgs.nixlore.dev> <124063.rc640153286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124063#discussion_r645874678
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30106,7 +30106,9 @@ in
>  
>    faust2lv2 = callPackage ../applications/audio/faust/faust2lv2.nix { };
>  
> -  faustlive = callPackage ../applications/audio/faust/faustlive.nix { };
> +  faustlive = callPackage ../applications/audio/faust/faustlive.nix {
> +    llvm = llvm_10;

I've added myself as a maintainer.
@NegaNexus, if you'd like to take over, or add yourself, please do!
