From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: Fix some things for cross builds
Date: Wed, 06 Oct 2021 21:00:47 +0000
Message-ID: <138321.rc723672506@nixpkgs.nixlore.dev>
In-Reply-To: <138321.rc711577409@nixpkgs.nixlore.dev>
References: <138321@nixpkgs.nixlore.dev> <138321.rc711577409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138321#discussion_r723672506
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

I went with `extraRustcOptsForBuildRs`.
