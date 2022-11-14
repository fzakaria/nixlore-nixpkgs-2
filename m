From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustic-rs: init at 0.3.2
Date: Mon, 14 Nov 2022 20:35:37 +0000
Message-ID: <201135.rc1022040527@nixpkgs.nixlore.dev>
In-Reply-To: <201135.rc1021922732@nixpkgs.nixlore.dev>
References: <201135@nixpkgs.nixlore.dev> <201135.rc1021922732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201135#discussion_r1022040527
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/rustic-rs/default.nix b/pkgs/tools/backup/rustic-rs/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, fetchFromGitHub, rustPlatform, stdenv, darwin, installShellFiles }:

When you said to "inherit darwin from callpackage" I though you mean it exactly like this.

I will take a look into how it is done elsewhere and then try to remember to do it that way on the next bump.
