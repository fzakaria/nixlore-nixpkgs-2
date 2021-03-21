From: "djwf" <djwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] empty: init at 0.6.21b
Date: Sun, 21 Mar 2021 01:57:59 +0000
Message-ID: <116067.rc598207055@nixpkgs.nixlore.dev>
In-Reply-To: <116067.rc598185726@nixpkgs.nixlore.dev>
References: <116067@nixpkgs.nixlore.dev> <116067.rc598185726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116067#discussion_r598207055
X-GitHub-Login: djwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/empty/default.nix b/pkgs/tools/misc/empty/default.nix
> @@ -0,0 +1,47 @@
> +{ fetchzip, lib, stdenv, which }:
> +
> +let
> +  pname = "empty";
> +  version = "0.6.21b";
> +in stdenv.mkDerivation {
> +  inherit pname version;

Done and pushed.
