From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resumed: init at 3.0.1
Date: Sun, 14 May 2023 21:15:17 +0000
Message-ID: <228786.rc1193210326@nixpkgs.nixlore.dev>
In-Reply-To: <228786.rc1180783528@nixpkgs.nixlore.dev>
References: <228786@nixpkgs.nixlore.dev> <228786.rc1180783528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228786#discussion_r1193210326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/resumed/default.nix b/pkgs/applications/misc/resumed/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildNpmPackage, fetchFromGitHub }:
> +
> +buildNpmPackage rec {

We don't need this here
