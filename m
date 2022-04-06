From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rust: bindgen fixes
Date: Wed, 06 Apr 2022 08:58:46 +0000
Message-ID: <167499.rc843686538@nixpkgs.nixlore.dev>
In-Reply-To: <167499.rc843684018@nixpkgs.nixlore.dev>
References: <167499@nixpkgs.nixlore.dev> <167499.rc843684018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167499#discussion_r843686538
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustfmt.nix b/pkgs/development/compilers/rust/rustfmt.nix
> @@ -21,6 +21,8 @@ rustPlatform.buildRustPackage rec {
>    CFG_RELEASE = rustPlatform.rust.rustc.version;
>    CFG_RELEASE_CHANNEL = "stable";
>  
> +  patches = [ ./rustfmt-fix-self-tests.patch ];

Not really, upstream rustc just does big merges from the rustfmt repo from time to time, so there's no individual commit with a fix we can pick.
