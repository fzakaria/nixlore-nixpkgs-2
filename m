From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-rr: 0.1.3 -> 0.2.0
Date: Fri, 08 Apr 2022 16:20:30 +0000
Message-ID: <167898.rc846292928@nixpkgs.nixlore.dev>
In-Reply-To: <167898.patch.84865c071a7d@nixpkgs.nixlore.dev>
References: <167898@nixpkgs.nixlore.dev> <167898.patch.84865c071a7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167898#discussion_r846292928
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

```suggestion
  version = "0.2.0";
```
