From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rust: bindgen fixes
Date: Wed, 06 Apr 2022 09:36:00 +0000
Message-ID: <167499.rc843722818@nixpkgs.nixlore.dev>
In-Reply-To: <167499.rc843684018@nixpkgs.nixlore.dev>
References: <167499@nixpkgs.nixlore.dev> <167499.rc843684018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167499#discussion_r843722818
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustfmt.nix b/pkgs/development/compilers/rust/rustfmt.nix
> @@ -21,6 +21,8 @@ rustPlatform.buildRustPackage rec {
>    CFG_RELEASE = rustPlatform.rust.rustc.version;
>    CFG_RELEASE_CHANNEL = "stable";
>  
> +  patches = [ ./rustfmt-fix-self-tests.patch ];

Okay, upstream patch is no good. Please add a comment instead. "fixed upstream, can be removed next release" or similar.
