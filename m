From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.datadog_trace: 0.82.0 -> 0.89.0
Date: Mon, 10 Jul 2023 07:48:51 +0000
Message-ID: <242166.rc1257856542@nixpkgs.nixlore.dev>
In-Reply-To: <242166.rc1257571588@nixpkgs.nixlore.dev>
References: <242166@nixpkgs.nixlore.dev> <242166.rc1257571588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242166#discussion_r1257856542
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-pecl.nix b/pkgs/build-support/build-pecl.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, php, autoreconfHook, fetchurl, re2c, nix-update-script }:
> +{ stdenv, lib, php, autoreconfHook, fetchurl, re2c, nix-update-script }@imports:

The [`build-pecl.nix`](https://github.com/NixOS/nixpkgs/blob/php/extensions/bump-datadog-trace/pkgs/build-support/build-pecl.nix#L0-L1) is a binary lambda function. There's a first set of parameters using `@imports`, and the second one using `@args` already.

Should I change something there?
