From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Fri, 28 May 2021 05:53:26 +0000
Message-ID: <122158.rc641286186@nixpkgs.nixlore.dev>
In-Reply-To: <122158.rc640515353@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev> <122158.rc640515353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#discussion_r641286186
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -107,6 +107,53 @@ rustPlatform.buildRustPackage rec {
> [...]
> +
> +  # ...
> +}
> +
> +```
> +
> +The output hash can be obtained by initially leaving the hash out and building
> +the derivation. Nix will then report the expected hash.

I copied the wording from the later section on integrating importCargoLock in mixed-language projects.
