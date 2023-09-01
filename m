From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uftpd: init at 2.15
Date: Fri, 01 Sep 2023 21:42:25 +0000
Message-ID: <252836.rc1313556882@nixpkgs.nixlore.dev>
In-Reply-To: <252836.patch.6e5c5bdaad5b@nixpkgs.nixlore.dev>
References: <252836@nixpkgs.nixlore.dev> <252836.patch.6e5c5bdaad5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252836#discussion_r1313556882
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ftp/uftpd/default.nix b/pkgs/servers/ftp/uftpd/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook, libuev, libite }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "uftpd";
> +  version = "2.15";
> +  src = fetchFromGitHub ({

Same in this file
