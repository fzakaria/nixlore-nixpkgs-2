From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: init at 0.3.2
Date: Tue, 15 Nov 2022 10:03:05 +0000
Message-ID: <201135.rc1022586352@nixpkgs.nixlore.dev>
In-Reply-To: <201135.rc1021922732@nixpkgs.nixlore.dev>
References: <201135@nixpkgs.nixlore.dev> <201135.rc1021922732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201135#discussion_r1022586352
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/rustic-rs/default.nix b/pkgs/tools/backup/rustic-rs/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, fetchFromGitHub, rustPlatform, stdenv, darwin, installShellFiles }:

As I said, I have no idea why it's done. Just noting that it's the current convention.
