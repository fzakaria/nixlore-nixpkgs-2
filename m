From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Mon, 10 May 2021 05:48:46 +0000
Message-ID: <122158.rc629063816@nixpkgs.nixlore.dev>
In-Reply-To: <122158.rc628957475@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev> <122158.rc628957475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#discussion_r629063816
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -107,6 +107,53 @@ rustPlatform.buildRustPackage rec {
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "myproject";
> +  version = "1.0.0";
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +    outputHash = {
> +      "finalfusion-0.14.0" = "sha256-BCSPsshTB2G2KV76xwU1LgovewrhF04O5FCz+5texJ0=";

Replaced by non-SRI hashes in the documentation and test cases.
