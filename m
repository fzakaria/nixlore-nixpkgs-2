From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-rr: 0.1.3 -> 0.2.0
Date: Fri, 08 Apr 2022 16:23:48 +0000
Message-ID: <167898.rc846295233@nixpkgs.nixlore.dev>
In-Reply-To: <167898.rc846292928@nixpkgs.nixlore.dev>
References: <167898@nixpkgs.nixlore.dev> <167898.rc846292928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167898#discussion_r846295233
X-GitHub-Login: thiagokokada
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

The reason for this is because otherwise the metadata of the package will not match what is expected. So never add `v` before the version number, always add it only where needed.
