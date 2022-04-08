From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvmtool: init at 2021-12-14
Date: Fri, 08 Apr 2022 11:21:45 +0000
Message-ID: <167618.rc846012098@nixpkgs.nixlore.dev>
In-Reply-To: <167618.patch.e7dd2d60d6d8@nixpkgs.nixlore.dev>
References: <167618@nixpkgs.nixlore.dev> <167618.patch.e7dd2d60d6d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167618#discussion_r846012098
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/kvmtool/default.nix b/pkgs/applications/virtualization/kvmtool/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchgit, fetchurl, lib }:
> +
> +stdenv.mkDerivation {
> +  pname = "kvmtool";
> +  version = "2021-12-14";

iirc we've sort of standardized on prefixing versions with "unstable-" for software that does not do "proper" releases
