From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add fetchpijul function.
Date: Sat, 01 Jul 2023 11:20:28 +0000
Message-ID: <240808.rc1248774726@nixpkgs.nixlore.dev>
In-Reply-To: <240808.rc1248335038@nixpkgs.nixlore.dev>
References: <240808@nixpkgs.nixlore.dev> <240808.rc1248335038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240808#discussion_r1248774726
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/default.nix b/pkgs/build-support/fetchpijul/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenvNoCC, pijul, lib }:
> +
> +lib.makeOverridable (
> +{ url
> +, sha256 ? ""

Ah, I was inspired by `fetchfossil` which only supports sha256, but fair enough, I'll add that
