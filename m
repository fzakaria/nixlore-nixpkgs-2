From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cargo-embed: fix darwin build
Date: Mon, 23 Aug 2021 14:16:44 +0000
Message-ID: <135445.rc694013541@nixpkgs.nixlore.dev>
In-Reply-To: <135445.rc693945815@nixpkgs.nixlore.dev>
References: <135445@nixpkgs.nixlore.dev> <135445.rc693945815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135445#discussion_r694013541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12220,7 +12220,9 @@ with pkgs;
>    cargo-deny = callPackage ../development/tools/rust/cargo-deny {
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
> -  cargo-embed = callPackage ../development/tools/rust/cargo-embed { };
> +  cargo-embed = callPackage ../development/tools/rust/cargo-embed {

Please don't hide comments and instead mark the conversation as resolved.
