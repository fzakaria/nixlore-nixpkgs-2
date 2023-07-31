From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl: init at 3.5.5
Date: Mon, 31 Jul 2023 08:29:03 +0000
Message-ID: <246317.rc1278955736@nixpkgs.nixlore.dev>
In-Reply-To: <246317.patch.b4395db6756b@nixpkgs.nixlore.dev>
References: <246317@nixpkgs.nixlore.dev> <246317.patch.b4395db6756b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246317#discussion_r1278955736
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl/default.nix b/pkgs/games/hmcl/default.nix
> @@ -0,0 +1,95 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, makeWrapper

use `makeBinaryWrapper` in place of `makeWrapper` for a better compatibility with Darwin platforms.
