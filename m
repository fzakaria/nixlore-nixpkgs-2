From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remctl: init at 3.17
Date: Wed, 11 May 2022 15:06:46 +0000
Message-ID: <110336.rc870435362@nixpkgs.nixlore.dev>
In-Reply-To: <110336@nixpkgs.nixlore.dev>
References: <110336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110336#discussion_r870435362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/remctl/default.nix b/pkgs/tools/networking/remctl/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenv, lib, autoreconfHook, fetchgit, libkrb5, libevent, openssl, perl
> +, pkg-config }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "remctl";
> +  version = "3.17";

Can we get 3.18 from https://github.com/rra/remctl ? I can't seem to browse their git.
