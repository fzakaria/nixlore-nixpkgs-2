From: "ztmr" <ztmr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] yottadb: init at r2.02, nixos/yottadb: init
Date: Sun, 10 Apr 2022 16:57:32 +0000
Message-ID: <167220.rc846813748@nixpkgs.nixlore.dev>
In-Reply-To: <167220.rc846038022@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev> <167220.rc846038022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220#discussion_r846813748
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/yottadb/default.nix b/pkgs/development/yottadb/default.nix
> @@ -0,0 +1,168 @@
> +{
> +  lib, gcc10Stdenv, fetchFromGitLab, pkgs, writeText
> +}:
> +
> +gcc10Stdenv.mkDerivation rec {
> +  pname = "yottadb";
> +  version = "r1.34";

No problem, will change, makes sense.
