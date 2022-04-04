From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smartdns: 35 -> 36
Date: Mon, 04 Apr 2022 05:54:24 +0000
Message-ID: <167078.rc841386325@nixpkgs.nixlore.dev>
In-Reply-To: <167078.patch.daaeb8af9c49@nixpkgs.nixlore.dev>
References: <167078@nixpkgs.nixlore.dev> <167078.patch.daaeb8af9c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167078#discussion_r841386325
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/smartdns/default.nix b/pkgs/tools/networking/smartdns/default.nix
> @@ -1,34 +1,32 @@
> -{ lib, stdenv, fetchFromGitHub, openssl }:
> +{ lib, stdenv, fetchFromGitHub, openssl, testVersion, smartdns }:

I am not familiar with testVersion, and it seems to me weird to have self reference here.
