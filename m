From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locate-dominating-file: init 0.0.1
Date: Fri, 13 Jan 2023 02:19:44 +0000
Message-ID: <210256.rc1068853057@nixpkgs.nixlore.dev>
In-Reply-To: <210256.r1246814375@nixpkgs.nixlore.dev>
References: <210256@nixpkgs.nixlore.dev> <210256.r1246814375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210256#discussion_r1068853057
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/locate-dominating-file/default.nix b/pkgs/development/tools/locate-dominating-file/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  bash,
> +  lib,
> +  stdenv,
> +  getopt,
> +  fetchFromGitHub,
> +}: let
> +  batsPkg = bats.withLibraries (p: [p.bats-support p.bats-assert]);
> +  version = "v0.0.1";

`version` should start with a digit - except maybe `unstable-YYYY-MM-DD` (when picking a particular VCS commit).
