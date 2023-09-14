From: "avrahamappel" <avrahamappel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpactor: slight refactor
Date: Thu, 14 Sep 2023 03:58:00 +0000
Message-ID: <254817.rc1325324885@nixpkgs.nixlore.dev>
In-Reply-To: <254817.rc1323804795@nixpkgs.nixlore.dev>
References: <254817@nixpkgs.nixlore.dev> <254817.rc1323804795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254817#discussion_r1325324885
X-GitHub-Login: avrahamappel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/phpactor/default.nix b/pkgs/development/tools/phpactor/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenvNoCC, fetchFromGitHub, php, phpPackages }:
> +{ lib, stdenvNoCC, fetchFromGitHub, makeWrapper, php, phpPackages }:

For sure, just curious what the reason is to prefer makeBinaryWrapper over makeWrapper? I couldn't find much in the way of documentation
