From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] php80: 8.0.14 -> 8.0.15
Date: Thu, 10 Feb 2022 11:01:39 +0000
Message-ID: <158560.rc803551820@nixpkgs.nixlore.dev>
In-Reply-To: <158560.rc803551139@nixpkgs.nixlore.dev>
References: <158560@nixpkgs.nixlore.dev> <158560.rc803551139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158560#discussion_r803551820
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/8.0.nix b/pkgs/development/interpreters/php/8.0.nix
> @@ -1,11 +1,13 @@
> -{ callPackage, lib, stdenv, ... }@_args:
> +{ fetchpatch, callPackage, lib, stdenv, ... }@_args:

Yep, I have to remove it. The patch doesn't seems to fix the issue anyway.
