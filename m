From: "lrworth" <lrworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unused: init at 0.2.1
Date: Fri, 18 Dec 2020 01:50:12 +0000
Message-ID: <107077.rc545520833@nixpkgs.nixlore.dev>
In-Reply-To: <107077.rc544752736@nixpkgs.nixlore.dev>
References: <107077@nixpkgs.nixlore.dev> <107077.rc544752736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107077#discussion_r545520833
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/unused/default.nix b/pkgs/development/tools/unused/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, rustPackages_1_45, cmake }:
> +rustPackages_1_45.rustPlatform.buildRustPackage rec {

Thanks @marsam! I've updated the comment with the information you provided.
