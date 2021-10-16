From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docs: improve Rust language guide
Date: Sat, 16 Oct 2021 14:34:46 +0000
Message-ID: <141288.rc730271079@nixpkgs.nixlore.dev>
In-Reply-To: <141288.patch.ef2bcab79f2c@nixpkgs.nixlore.dev>
References: <141288@nixpkgs.nixlore.dev> <141288.patch.ef2bcab79f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141288#discussion_r730271079
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -887,39 +887,30 @@ rustc 1.26.0-nightly (188e693b3 2018-03-26)
> [...]
> -Mozilla provides an overlay for nixpkgs to bring a nightly version of Rust into scope.
> -This overlay can _also_ be used to install recent unstable or stable versions
> -of Rust, if desired.
> +There are two community maintained approaches to Rust toolchain management:
> +- [oxalica's Rust overlay](https://github.com/oxalica/rust-overlay)
> +- [fenix](https://github.com/nix-community/fenix)
> +
> +Oxalica's overlay works like the Mozilla overlay and contains older toolchains.

if we don't talk about the mozilla overlay anymore, this sentence might be a little confusing to newcomers.
How about `Oxalica's overlay allows you to select a particular rust version and its component. [Detailed usage](ref to a later section)`
