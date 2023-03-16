From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/../rust.section.md: fix incorrect header depths
Date: Thu, 16 Mar 2023 07:22:56 +0000
Message-ID: <187919.rc1138220736@nixpkgs.nixlore.dev>
In-Reply-To: <187919.patch.e369d78b70bb@nixpkgs.nixlore.dev>
References: <187919@nixpkgs.nixlore.dev> <187919.patch.e369d78b70bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187919#discussion_r1138220736
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -642,7 +642,228 @@ buildPythonPackage rec {
> [...]
> +
> +```ShellSession
> +$ cargo new hello
> +$ cd hello
> +$ cargo build
> +     Compiling hello v0.1.0 (file:///tmp/hello)
> +     Finished dev [unoptimized + debuginfo] target(s) in 0.20 secs
> +$ carnix -o hello.nix --src ./. Cargo.lock --standalone

crate2nix generate?
