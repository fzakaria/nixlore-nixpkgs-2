From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tarpaulin: add aarch64 support
Date: Fri, 03 Mar 2023 21:55:54 +0000
Message-ID: <219411.rc1125054444@nixpkgs.nixlore.dev>
In-Reply-To: <219411.patch.4b853137a634@nixpkgs.nixlore.dev>
References: <219411@nixpkgs.nixlore.dev> <219411.patch.4b853137a634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219411#discussion_r1125054444
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/cargo-tarpaulin/default.nix b/pkgs/development/tools/analysis/cargo-tarpaulin/default.nix
> @@ -26,6 +26,6 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://github.com/xd009642/tarpaulin";
>      license = with licenses; [ mit /* or */ asl20 ];
>      maintainers = with maintainers; [ hugoreeves ];
> -    platforms = lib.platforms.x86_64;
> +    platforms = lib.platforms.unix;

`buildRustPackage` already does that
```suggestion
```
https://github.com/NixOS/nixpkgs/blob/d16c79b22de3e5de4fde3342dae29876208ab766/pkgs/build-support/rust/build-rust-package/default.nix#L159
