From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docs/rust: improve docs for nightly usage
Date: Sat, 04 Mar 2023 03:46:43 +0000
Message-ID: <219447.rc1125283541@nixpkgs.nixlore.dev>
In-Reply-To: <219447.rc1125277587@nixpkgs.nixlore.dev>
References: <219447@nixpkgs.nixlore.dev> <219447.rc1125277587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219447#discussion_r1125283541
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -686,148 +686,126 @@ $ cargo build
> [...]
>  
> -### Controlling Rust Version Inside `nix-shell` {#controlling-rust-version-inside-nix-shell}
> +## Using community maintained Rust toolchains {#using-community-maintained-rust-toolchains}
>  
> -To control your rust version (i.e. use nightly) from within `shell.nix` (or
> -other nix expressions) you can use the following `shell.nix`
> +> Note: The following projects cannot be used within nixpkgs since [IFD](#ssec-import-from-derivation) is disallowed.
> +> To package things that require Rust nightly, `RUSTC_BOOTSTRAP = true;` can sometimes be used as a hack.

Thanks, that's exactly what I wanted
