From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/../rust.section.md: fix incorrect header depths
Date: Thu, 16 Mar 2023 07:23:32 +0000
Message-ID: <187919.rc1138221204@nixpkgs.nixlore.dev>
In-Reply-To: <187919.patch.e369d78b70bb@nixpkgs.nixlore.dev>
References: <187919@nixpkgs.nixlore.dev> <187919.patch.e369d78b70bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187919#discussion_r1138221204
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -642,7 +642,228 @@ buildPythonPackage rec {
> [...]
> +}
> +```
> +
> +In particular, note that the argument given as `--src` is copied
> +verbatim to the source. If we look at a more complicated
> +dependencies, for instance by adding a single line `libc="*"` to our
> +`Cargo.toml`, we first need to run `cargo build` to update the
> +`Cargo.lock`. Then, `carnix` needs to be run again, and produces the

```suggestion
`Cargo.lock`. Then, `crate2nix` needs to be run again, and produces the
```
