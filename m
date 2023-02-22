From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbo: 1.7.0 -> 1.8.1
Date: Wed, 22 Feb 2023 08:15:59 +0000
Message-ID: <217476.rc1113970916@nixpkgs.nixlore.dev>
In-Reply-To: <217476.rc1113271702@nixpkgs.nixlore.dev>
References: <217476@nixpkgs.nixlore.dev> <217476.rc1113271702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217476#discussion_r1113970916
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
> @@ -64,7 +64,7 @@ rustPlatform.buildRustPackage rec {
>    ];
>    RELEASE_TURBO_CLI = "true";
>  
> -  cargoSha256 = "ENw6NU3Fedd+OJEEWgL8A54aowNqjn3iv7rxlr+/4ZE=";
> +  cargoSha256 = "sha256-swq8cOAM0AOvFtyHLyJgi/ngZ8vxGxylINMFzJH/Pd8=";
>    RUSTC_BOOTSTRAP = 1;
>    nativeBuildInputs = [
>      pkg-config

done in 854da6f0bc17c78c1b18f1f5763c3acfe787e586
