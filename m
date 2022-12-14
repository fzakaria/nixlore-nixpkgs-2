From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-chef: init at 0.1.50
Date: Wed, 14 Dec 2022 17:46:35 +0000
Message-ID: <206068.rc1048779515@nixpkgs.nixlore.dev>
In-Reply-To: <206068.patch.56472fc512f7@nixpkgs.nixlore.dev>
References: <206068@nixpkgs.nixlore.dev> <206068.patch.56472fc512f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206068#discussion_r1048779515
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-chef/default.nix b/pkgs/development/tools/rust/cargo-chef/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, stdenv, fetchurl, runCommand, fetchCrate, rustPlatform, Security, openssl

This file isn't called anywhere and also most of these inputs aren't being used
