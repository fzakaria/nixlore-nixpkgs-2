From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicgl: fix build for x86_64-darwin
Date: Mon, 22 Nov 2021 04:57:05 +0000
Message-ID: <146966.rc753944537@nixpkgs.nixlore.dev>
In-Reply-To: <146966.rc753943383@nixpkgs.nixlore.dev>
References: <146966@nixpkgs.nixlore.dev> <146966.rc753943383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146966#discussion_r753944537
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/biology/bicgl/default.nix b/pkgs/development/libraries/science/biology/bicgl/default.nix
> @@ -26,6 +28,6 @@ stdenv.mkDerivation rec {
>      description = "Brain Imaging Centre graphics library";
>      maintainers = with maintainers; [ bcdarwin ];
>      platforms = platforms.unix;
> -    license   = licenses.free;
> +    license = licenses.free;

This project appears to be part of an umbrella project with a GPL-3.0 license: 

https://github.com/BIC-MNI/minc-toolkit-v2
