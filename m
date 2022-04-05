From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustfmt: stop pretending we're on nightly
Date: Tue, 05 Apr 2022 22:15:22 +0000
Message-ID: <167431.rc843305474@nixpkgs.nixlore.dev>
In-Reply-To: <167431.rc843298016@nixpkgs.nixlore.dev>
References: <167431@nixpkgs.nixlore.dev> <167431.rc843298016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167431#discussion_r843305474
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustfmt.nix b/pkgs/development/compilers/rust/rustfmt.nix
> @@ -18,8 +18,8 @@ rustPlatform.buildRustPackage rec {
>  
>    # As of rustc 1.45.0, these env vars are required to build rustfmt (due to
>    # https://github.com/rust-lang/rust/pull/72001)
> -  CFG_RELEASE = "${rustPlatform.rust.rustc.version}-nightly";
> -  CFG_RELEASE_CHANNEL = "nightly";
> +  CFG_RELEASE = "${rustPlatform.rust.rustc.version}";

Applied.
