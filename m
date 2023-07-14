From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add fetchpijul function.
Date: Fri, 14 Jul 2023 17:37:33 +0000
Message-ID: <240808.rc1263980744@nixpkgs.nixlore.dev>
In-Reply-To: <240808.patch.080e97c7f970@nixpkgs.nixlore.dev>
References: <240808@nixpkgs.nixlore.dev> <240808.patch.080e97c7f970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240808#discussion_r1263980744
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/default.nix b/pkgs/build-support/fetchpijul/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenvNoCC, pijul, lib }:

minor nit: the usual order for most packages is: `{ lib, stdenvNoCC, pijul }`.
