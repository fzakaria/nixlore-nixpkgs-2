From: "christianparpart" <christianparpart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] contour: 0.3.1.200 -> 0.3.12.262
Date: Fri, 01 Dec 2023 09:25:36 +0000
Message-ID: <238711.rc1411829238@nixpkgs.nixlore.dev>
In-Reply-To: <238711.rc1411385426@nixpkgs.nixlore.dev>
References: <238711@nixpkgs.nixlore.dev> <238711.rc1411385426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238711#discussion_r1411829238
X-GitHub-Login: christianparpart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/termbench-pro/default.nix b/pkgs/development/libraries/termbench-pro/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchFromGitHub, cmake, fmt }:
> +
> +stdenv.mkDerivation {
> +  pname = "termbench-pro";
> +  version = "unstable-2023-01-26";

termbench-pro can be skipped for building (and packaging). This is a maintainer's dependency to investigate on potential performance bottlenecks. Thanks for bringing this up, we can indeed make it a release soonish (though, this is not top priority right now :) )
