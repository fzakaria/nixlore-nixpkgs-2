From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdfresize: init at 1.5
Date: Wed, 04 May 2022 23:25:32 +0000
Message-ID: <114156.rc865458183@nixpkgs.nixlore.dev>
In-Reply-To: <114156.patch.d4b3932c4433@nixpkgs.nixlore.dev>
References: <114156@nixpkgs.nixlore.dev> <114156.patch.d4b3932c4433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114156#discussion_r865458183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bdfresize/default.nix b/pkgs/tools/misc/bdfresize/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bdfresize";
> +  version = "1.5";
> +
> +  src = fetchTarball {

Please use fetchurl or fetchzip.
