From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faust2: unstable-2020-08-27 -> 2.30.5, faustlive: unstable-dev-2020-08-03 -> 2.5.5
Date: Wed, 26 May 2021 22:07:31 +0000
Message-ID: <124063.rc640153286@nixpkgs.nixlore.dev>
In-Reply-To: <124063.r669585315@nixpkgs.nixlore.dev>
References: <124063@nixpkgs.nixlore.dev> <124063.r669585315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124063#discussion_r640153286
X-GitHub-Login: hrhino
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

any reason not to just depend on `llvm_10` in `faustlive.nix`?
