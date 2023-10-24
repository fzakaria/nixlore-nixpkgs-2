From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Tue, 24 Oct 2023 12:14:38 +0000
Message-ID: <256590.rc1370065246@nixpkgs.nixlore.dev>
In-Reply-To: <256590.r1694695561@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.r1694695561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1370065246
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Csu/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Csu/default.nix
> @@ -1,7 +1,10 @@
> -{ lib, appleDerivation', stdenv }:
> -
> -appleDerivation' stdenv {
> +{ lib
> +, Libsystem

This isn't used and I don't think it serves the same unconditional override purpose?
