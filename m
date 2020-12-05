From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv/cross-compilation: convert to markdown
Date: Sat, 05 Dec 2020 05:48:37 +0000
Message-ID: <105364.rc536521131@nixpkgs.nixlore.dev>
In-Reply-To: <105364.patch.71a7249a483d@nixpkgs.nixlore.dev>
References: <105364@nixpkgs.nixlore.dev> <105364.patch.71a7249a483d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105364#discussion_r536521131
X-GitHub-Login: ryantm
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

Are we able to use backticks here so we can say it is highlighted with nix?
