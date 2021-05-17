From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-bindgen: Update cargoSha256
Date: Mon, 17 May 2021 10:42:45 +0000
Message-ID: <123349.rc633423845@nixpkgs.nixlore.dev>
In-Reply-To: <123349.patch.d9c1d0f12308@nixpkgs.nixlore.dev>
References: <123349@nixpkgs.nixlore.dev> <123349.patch.d9c1d0f12308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123349#discussion_r633423845
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/bindgen/default.nix b/pkgs/development/tools/rust/bindgen/default.nix
> @@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "sha256-0d8+Rkb4h1DoFUQ7u2/kPR/fUUz0YvI+hNT4iXL3mxY=";
>    };
>  
> -  cargoSha256 = "sha256-cUDOi3QwjEJaBXGSQZQ76gZ702QLNok8fr6U2q+tVao=";
> +  cargoSha256 = "sha256:0r60smhlx1992a1s1k5sxjpdqllb2xsqcimgx3ldp5fdkfphk3cw";

```suggestion
  cargoSha256 = "0r60smhlx1992a1s1k5sxjpdqllb2xsqcimgx3ldp5fdkfphk3cw";
```
