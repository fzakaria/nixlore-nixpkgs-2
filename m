From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-doc: 0.5.3->0.5.4 to support nix 2.9.0
Date: Wed, 01 Jun 2022 00:14:49 +0000
Message-ID: <175567.rc886224314@nixpkgs.nixlore.dev>
In-Reply-To: <175567.patch.4729707e40d2@nixpkgs.nixlore.dev>
References: <175567@nixpkgs.nixlore.dev> <175567.patch.4729707e40d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175567#discussion_r886224314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-doc/default.nix b/pkgs/tools/package-management/nix-doc/default.nix
> @@ -2,21 +2,21 @@
> [...]
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> -  cargoSha256 = "sha256-BTMFoZ8HqbgUXkVyydOkcQZ10TLE8KsGRdt+xhBKJVc=";
> +  cargoSha256 = "sha256-LpcAMsBeNa2GDGN7+9rTtkQluPfHSnAxanRtDtRahzc=";
>  
>    meta = with lib; {
>      description = "An interactive Nix documentation tool";

btw meta.platforms.unix is the default for buildRustPackage and should not be repeated.
