From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbo: 1.7.0 -> 1.8.1
Date: Tue, 21 Feb 2023 22:01:45 +0000
Message-ID: <217476.rc1113613525@nixpkgs.nixlore.dev>
In-Reply-To: <217476.rc1113271702@nixpkgs.nixlore.dev>
References: <217476@nixpkgs.nixlore.dev> <217476.rc1113271702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217476#discussion_r1113613525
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

No idea about any of that tbh... I grepped nixpkgs and copied something in https://github.com/NixOS/nixpkgs/pull/217476/commits/23f14c7f98f7d74b370f7870a8024eb2f585047d , is that correct?
