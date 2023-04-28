From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resumed: init at 3.0.1
Date: Fri, 28 Apr 2023 20:18:22 +0000
Message-ID: <228786.rc1180783528@nixpkgs.nixlore.dev>
In-Reply-To: <228786.patch.743c4833d4c0@nixpkgs.nixlore.dev>
References: <228786@nixpkgs.nixlore.dev> <228786.patch.743c4833d4c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228786#discussion_r1180783528
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/resumed/default.nix b/pkgs/applications/misc/resumed/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildNpmPackage, fetchFromGitHub }:
> +
> +buildNpmPackage rec {

Apparently `buildNpmPackage` does not support the `(finalAttrs: { ... })` format?
