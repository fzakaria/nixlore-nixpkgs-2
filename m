From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv/cross-compilation: convert to markdown
Date: Sat, 05 Dec 2020 06:49:47 +0000
Message-ID: <105364.rc536529920@nixpkgs.nixlore.dev>
In-Reply-To: <105364.rc536521131@nixpkgs.nixlore.dev>
References: <105364@nixpkgs.nixlore.dev> <105364.rc536521131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105364#discussion_r536529920
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -0,0 +1,185 @@
> [...]
> +```ShellSession
> +$ nix-build '<nixpkgs>' --arg crossSystem '(import <nixpkgs/lib>).systems.examples.fooBarBaz' -A whatever
> +```
> +
> +
> +> **Note**: Eventually we would like to make these platform examples an unnecessary convenience so that
> +>
> +>     $ nix-build '<nixpkgs>' --arg crossSystem '{ config = "<arch>-<os>-<vendor>-<abi>"; }' -A whatever

I tried doing that but it was parsed as code, so the entire block was displayed in indented monospace.
