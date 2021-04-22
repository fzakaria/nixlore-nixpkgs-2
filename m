From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Thu, 22 Apr 2021 21:42:50 +0000
Message-ID: <119719.rc618757250@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.32e6d672bc70@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.32e6d672bc70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r618757250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/libevhtp.nix b/pkgs/servers/seafile-server/libevhtp.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, libevent }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libevhtp";
> +  version = "8.0.4";

Please use unstable-XXXX-XX-XX.
