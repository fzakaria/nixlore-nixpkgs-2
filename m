From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.49.0 -> 1.50.0
Date: Sat, 13 Feb 2021 00:00:53 +0000
Message-ID: <112792.rc575581617@nixpkgs.nixlore.dev>
In-Reply-To: <112792.rc575563301@nixpkgs.nixlore.dev>
References: <112792@nixpkgs.nixlore.dev> <112792.rc575563301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112792#discussion_r575581617
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10715,14 +10715,14 @@ in
>    rust_1_45 = callPackage ../development/compilers/rust/1_45.nix {
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
>    };
> -  rust_1_49 = callPackage ../development/compilers/rust/1_49.nix {
> +  rust_1_50 = callPackage ../development/compilers/rust/1_50.nix {

according to git history, it's related to musl https://github.com/NixOS/nixpkgs/issues/94228
