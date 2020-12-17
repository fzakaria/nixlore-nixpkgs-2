From: "lrworth" <lrworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unused: init at 0.2.1
Date: Thu, 17 Dec 2020 02:10:58 +0000
Message-ID: <107077.rc544758394@nixpkgs.nixlore.dev>
In-Reply-To: <107077.rc544752736@nixpkgs.nixlore.dev>
References: <107077@nixpkgs.nixlore.dev> <107077.rc544752736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107077#discussion_r544758394
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unused/default.nix b/pkgs/development/tools/unused/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, rustPackages_1_45, cmake }:
> +rustPackages_1_45.rustPlatform.buildRustPackage rec {

I explained this in [the commit message](https://github.com/NixOS/nixpkgs/pull/107077/commits/d51ff059c956ca9ad3c8974a122a03b7528034bd); do you think it should be in a comment as well?
