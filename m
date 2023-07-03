From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transmission_4: init at 4.0.3
Date: Mon, 03 Jul 2023 09:40:20 +0000
Message-ID: <241146.rc1250574270@nixpkgs.nixlore.dev>
In-Reply-To: <241146.rc1250564587@nixpkgs.nixlore.dev>
References: <241146@nixpkgs.nixlore.dev> <241146.rc1250564587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241146#discussion_r1250574270
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/libutp/3.4.nix b/pkgs/applications/networking/p2p/libutp/3.4.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, unstableGitUpdater }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libutp";
> +  version = "unstable-2017-01-02";

Indeed, forgot to update this. Fixed now, thanks!
