From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 19 Dec 2023 13:07:34 +0000
Message-ID: <251687.rc1431381477@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1431304102@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1431304102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1431381477
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/cryptpad/default.nix b/pkgs/servers/web-apps/cryptpad/default.nix
> @@ -0,0 +1,63 @@
> +{ lib, buildNpmPackage, fetchFromGitHub, nodejs, nixosTests }:
> +
> +buildNpmPackage rec {
> +  pname = "cryptpad";
> +  version = "5.4.0";

Definitely yes
