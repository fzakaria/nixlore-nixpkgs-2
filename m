From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-rr: 0.1.3 -> 0.2.0
Date: Fri, 08 Apr 2022 17:20:54 +0000
Message-ID: <167898.rc846336616@nixpkgs.nixlore.dev>
In-Reply-To: <167898.rc846292928@nixpkgs.nixlore.dev>
References: <167898@nixpkgs.nixlore.dev> <167898.rc846292928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167898#discussion_r846336616
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-rr/default.nix b/pkgs/development/tools/rust/cargo-rr/default.nix
> @@ -9,16 +9,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "cargo-rr";
> -  version = "0.1.3";
> +  version = "v0.2.0";

I fixed it.
