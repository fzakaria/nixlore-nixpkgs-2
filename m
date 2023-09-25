From: "anpandey" <anpandey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywb: Init at 2.7.4
Date: Mon, 25 Sep 2023 00:51:13 +0000
Message-ID: <189950.rc1335285911@nixpkgs.nixlore.dev>
In-Reply-To: <189950.rc1286462112@nixpkgs.nixlore.dev>
References: <189950@nixpkgs.nixlore.dev> <189950.rc1286462112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189950#discussion_r1335285911
X-GitHub-Login: anpandey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pywb/default.nix b/pkgs/tools/misc/pywb/default.nix
> @@ -0,0 +1,207 @@
> +{ lib, fetchFromGitHub, python39, stdenv }:
> +
> +with lib;
> +
> +let
> +  python = python39.override {

I've removed all the overrides, since most of them appear to be there for backwards-compatibility with Python 2. I did have to make a few trivial patches.
