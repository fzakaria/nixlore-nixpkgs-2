From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpick: init at 0.2.6
Date: Wed, 07 Jul 2021 09:42:20 +0000
Message-ID: <129516.rc665213691@nixpkgs.nixlore.dev>
In-Reply-To: <129516.patch.4bfe6ad113b6@nixpkgs.nixlore.dev>
References: <129516@nixpkgs.nixlore.dev> <129516.patch.4bfe6ad113b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129516#discussion_r665213691
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gpick/default.nix b/pkgs/tools/misc/gpick/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchgit, cmake, glib, boost, pkg-config, gtk3, ragel, lua, lib }:
> +
> +stdenv.mkDerivation rec {
> +  name = "gpick";
> +  version = "0.2.6";
> +
> +  src = fetchgit {

use fetchFromGitHub instead
