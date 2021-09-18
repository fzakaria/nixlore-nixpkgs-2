From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: Fix some things for cross builds
Date: Sat, 18 Sep 2021 11:25:17 +0000
Message-ID: <138321.rc711577409@nixpkgs.nixlore.dev>
In-Reply-To: <138321.patch.443076118675@nixpkgs.nixlore.dev>
References: <138321@nixpkgs.nixlore.dev> <138321.patch.443076118675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138321#discussion_r711577409
X-GitHub-Login: happysalada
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

I find it a bit confusing that extraRustcOpsForBuild is used in the configuration phase and extraRustcOps is used in the build phase.
Would it make sense to rename this to something like extracRustcOpsForConf ? Not sure, just thinking out loud.
