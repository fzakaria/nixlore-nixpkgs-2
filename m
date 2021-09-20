From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: Fix some things for cross builds
Date: Mon, 20 Sep 2021 14:19:24 +0000
Message-ID: <138321.rc712212668@nixpkgs.nixlore.dev>
In-Reply-To: <138321.rc711577409@nixpkgs.nixlore.dev>
References: <138321@nixpkgs.nixlore.dev> <138321.rc711577409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138321#discussion_r712212668
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
> @@ -13,7 +13,7 @@
>  , crateRenames
>  , crateVersion
>  , extraLinkFlags
> -, extraRustcOpts
> +, extraRustcOptsForBuild

I see, that is confusing. the "for build" is somewhat standard in that it means the "build platform", but not so standard in rust land.
