From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09] firefox: 82.03 -> 83.0, firefox-esr: 78.4.1esr -> 78.5.0esr
Date: Thu, 19 Nov 2020 14:12:11 +0000
Message-ID: <104260.rc526916571@nixpkgs.nixlore.dev>
In-Reply-To: <104260.patch.a59b42148971@nixpkgs.nixlore.dev>
References: <104260@nixpkgs.nixlore.dev> <104260.patch.a59b42148971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104260#discussion_r526916571
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9665,6 +9665,10 @@ in
>    rust-cbindgen = callPackage ../development/tools/rust/cbindgen {
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
> +  rust-cbindgen_0_15 = callPackage ../development/tools/rust/cbindgen/0_15.nix {

This file is missing.

```
getting status of '/home/hexa/.cache/nixpkgs-review/pr-104260-1/nixpkgs/pkgs/development/tools/rust/cbindgen/0_15.nix': No such file or directory
```
