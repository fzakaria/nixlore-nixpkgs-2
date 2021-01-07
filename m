From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.48.0 -> 1.49.0
Date: Thu, 07 Jan 2021 03:59:28 +0000
Message-ID: <108635.rc553096189@nixpkgs.nixlore.dev>
In-Reply-To: <108635.rc553089629@nixpkgs.nixlore.dev>
References: <108635@nixpkgs.nixlore.dev> <108635.rc553089629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108635#discussion_r553096189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10207,14 +10207,14 @@ in
>    rust_1_45 = callPackage ../development/compilers/rust/1_45.nix {
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
>    };
> -  rust_1_48 = callPackage ../development/compilers/rust/1_48.nix {

It wouldn't point to anything but would throw that users do not get an eval error if they used rust 1.48 directly.
